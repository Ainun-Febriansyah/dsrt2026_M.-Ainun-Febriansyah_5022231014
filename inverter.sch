v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -290 -210 -290 -110 {lab=#net1}
N -290 -210 10 -210 {lab=#net1}
N 10 -210 10 -180 {lab=#net1}
N 10 -150 80 -150 {lab=#net1}
N 80 -210 80 -150 {lab=#net1}
N 10 -210 80 -210 {lab=#net1}
N -70 -150 -30 -150 {lab=in}
N -70 -150 -70 -20 {lab=in}
N -70 -20 -30 -20 {lab=in}
N -150 -100 -70 -100 {lab=in}
N 10 10 10 40 {lab=0}
N -290 40 10 40 {lab=0}
N -290 -50 -290 40 {lab=0}
N -150 -40 -150 40 {lab=0}
N 10 -120 10 -50 {lab=out}
N 10 -20 90 -20 {lab=0}
N 90 -20 90 40 {lab=0}
N 10 40 90 40 {lab=0}
N 10 -90 80 -90 {lab=out}
N -190 40 -190 50 {lab=0}
C {sky130_fd_pr/nfet_01v8.sym} -10 -20 0 0 {name=M1
W=4
L=0.15
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} -10 -150 0 0 {name=M2
W=12
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {vsource.sym} -290 -80 0 0 {name=V1 value=1.8 }
C {vsource.sym} -150 -70 0 0 {name=V2 value="PULSE (0 1.8 1n 10p 10p 5n 10n)"}
C {lab_pin.sym} -150 -100 0 0 {name=p1 sig_type=std_logic lab=in}
C {lab_pin.sym} 80 -90 2 0 {name=p2 sig_type=std_logic lab=out}
C {gnd.sym} -190 50 0 0 {name=l1 lab=0}
C {code_shown.sym} 140 -140 0 0 {name=spice only_toplevel=false value="
.option wnflag=0
.option savecurrents
.control
save all
tran 0.01n 20n
plot in out
.endc
"}
C {code.sym} 110 90 0 0 {name=TT_MODELS 
only_toplevel=true
format="tcleval( @value )" 
value="
.lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt

.tran 0.01n 20n
"}
