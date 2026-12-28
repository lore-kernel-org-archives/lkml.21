Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470461;
	b=ROvhtVUJLbincoiO7+GSU207us9k7Cg882Pu8eAe1wFg24cUGA+ukH0J60QN4uWbFwgC
	 v14SH+M2Gx7JPgoPFAD5S5Ob4N2MMRz5DX5S/5oOecbyh7fTjFkMFIdSgzif4TIxscAM2
	 fgbTuBLs7k9hpRoYrR8dIKPmdZmj/9ATMPoHDIgFjlFIHrysM4wCtMTWe+DDkitB8SH04
	 TObjsxERMFfByt270HXgqSXxcsuXFhGeSvl7Ql/npfczSp9MfMkfWjdsFTd8if2RBO2a5
	 PGEEYYJ+tLkXMBdY/p5OJ3H7wilH1XZYlKG8xOhG7jD6oKaE4ukZjGkytV131sYwKZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470461;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xMjIgH/ksBTfBW05xUAkOXabVz8vCVibXVATkbp5gg8=;
	b=YQzVtXtUnlJzFZ30CT951ntfuxPX4/uqFxzXmjp6V5u3VvQu2llUelGh2FdMYXhzC613
	 sRc9VrUYlfp0KStWol/T5cVdO0k3y7gl2dWyQYy81sZBYa8qerkbtF4IFk0aqj8Kgm0gi
	 lMK+kP6D3JkXH68EyH8+CB3AbXDVLcqYZE/NcGE7+4EAfFLBIXzp/svqs6haKvPvKyZ1f
	 1RC7bWEjvhnNhZHdIkGnGjWGSIIL9e1Cy9hwfRTitcKUduzYP9zr/Zh0xKxO6tA+cs9db
	 g1WWngANit55Rn8hdbgCjKh7lGDGonkejkCw6DcmwTHDdstY807b8aey8qy3xxBPWxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Km++m0oN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37715606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 15:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Km++m0oN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 905401F000DA;
	Mon, 28 Dec 2026 15:07:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798470460;
	bh=xMjIgH/ksBTfBW05xUAkOXabVz8vCVibXVATkbp5gg8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Km++m0oN34JVvIO/OcoSeCmYTMjC3ffckvZnOtxEfkm3YweMK4iD8vldWmytsBiRV
	 V1vVNxifh64Sgr0PMlAqrkHFtrLLge0h0uEC+sQw+BAfJ74xEjE5qQuDvmOiLjiWp7
	 EhC54yGV5vWdTByoZD9QFnCAibcVPiMhrWfvFTBxCUra8mB5UMFmlNclXZ+bvbGCEB
	 G1AfoPP8Btq3z5KvlHfJEPXaJfftEIGrcFzY7TLMFOk/F/QfTb36jHsFR+20BNQVoX
	 jwaY//ubVyIygjXrDaPh1QE7OKWNejUAi+n90lIglhwqWR/Mn9x8oGUlDlMDVA5hKN
	 uws6Wk1MyAzJw==
Date: Mon, 28 Dec 2026 07:07:39 -0800
From: Drew Fustini <fustini@kernel.org>
To: Reinette Chatre <reinette.chatre@intel.com>
Cc: Tony Luck <tony.luck@intel.com>, Ben Horgan <ben.horgan@arm.com>,
	James Morse <james.morse@arm.com>,
	Dave Martin <Dave.Martin@arm.com>, Babu Moger <babu.moger@amd.com>,
	Fenghua Yu <fenghuay@nvidia.com>, Chen Yu <yu.c.chen@intel.com>,
	Jinjie Ruan <ruanjinjie@huawei.com>, Borislav Petkov <bp@alien8.de>,
	Thomas Gleixner <tglx@linutronix.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Peter Newman <peternewman@google.com>,
	"x86@kernel.org" <x86@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [RFC v3] arm,x86,fs/resctrl: Generic schema description Proof of
 Concept
Message-ID: <azJ7O3Aj4JMUKxFg@thelio>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>

On Thu, Nov 19, 2026 at 09:04:26PM -0800, Reinette Chatre wrote:
> Hi Everybody,
> 
> I believe that discussions around resctrl's upcoming support for multiple
> controls are starting to settle. This RFC aims to capture all the remaining
> items in implementation as well as documentation. Please point out to me if
> there is anything I missed.
> 
> RFC v3 of this PoC can be found at:
> git://git.kernel.org/pub/scm/linux/kernel/git/reinette/linux.git branch resctrl/controls_rfc_v3

Hi Reinette,

I rebased my CBQRI branch onto controls_rfc_v3 and tested it in QEMU.
The capacity controllers work with the branch as it is. The bandwidth
controller needs two things that the branch does not have, a resource
ID for memory bandwidth at node scope and a control name for a weight.

A CBQRI bandwidth controller is in the memory controller, so its domain
is a NUMA node. There is no throttle like MBA. Each group has Rbwb, the
number of bandwidth blocks reserved for it, and Mweight, a weight for
sharing the bandwidth that is not reserved or not used.

I registered Rbwb as MIN. Mweight is not a min or a max so I added WGHT
as a control name. The QEMU command line sets 1024 bandwidth blocks
(NBWBLKS) and up to 819 of them can be reserved (MRBWB):

                   MIN    WGHT
  min                1       0
  max              819     255
  resolution      1024     255
  unit             all     all
  new group          1     255
  default group    756     255

The default group gets the blocks that are left after the other 63
groups have one each.

Unit "all" works for MIN as the resolution is the number of blocks. I
don't think "all" fits a weight as the value is relative to the weights
of the other groups, but I used it with a resolution of 255 for now.

I think the bandwidth controller is an MB_NODE resource. With the
change below the driver registers MB_NODE in native control mode. The
QEMU machine has two NUMA nodes with a bandwidth controller each:

  # cat schemata
   MB_NODE_MIN:0=756;1=756
  MB_NODE_WGHT:0=255;1=255
            L2:4=fff;68=fff
            L3:6=ffff
  # ls info/MB_NODE
  control_mode  num_closids  schemata
  # cat info/MB_NODE/control_mode
  [native]

Both controls use RESCTRL_L3_NODE as that is the node scope the branch
has. The driver is in this branch [1], QEMU is in [2] and the command
line I used is in [3].

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 63afdd34bf33..c087a3ccaacd 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -91,6 +91,7 @@ static const char * const resctrl_ctrl_name[] = {
 	[RESCTRL_CTRL_NAME_DEF]		= "",
 	[RESCTRL_CTRL_NAME_MIN]		= "MIN",
 	[RESCTRL_CTRL_NAME_MAX]		= "MAX",
+	[RESCTRL_CTRL_NAME_WGHT]		= "WGHT",
 	[RESCTRL_CTRL_NAME_REGION0_MIN]		= "REGION0_MIN",
 	[RESCTRL_CTRL_NAME_REGION0_MAX]		= "REGION0_MAX",
 };
@@ -1886,6 +1887,7 @@ static unsigned int rdtgroup_portion_size(struct rdtgroup *rdtgrp,
 	switch (r->rid) {
 	case RDT_RESOURCE_MBA:
 	case RDT_RESOURCE_SMBA:
+	case RDT_RESOURCE_MB_NODE:
 		if (is_mba_sc(r, ctrl))
 			return d->mbps_val[rdtgrp->closid];
 		return resctrl_arch_get_config(r, ctrl, d, rdtgrp->closid, f->conf_type);
@@ -3009,6 +3011,8 @@ static unsigned long fflags_from_resource(struct rdt_resource *r)
 	case RDT_RESOURCE_MBA:
 	case RDT_RESOURCE_SMBA:
 		return RFTYPE_RES_MB;
+	case RDT_RESOURCE_MB_NODE:
+		return 0;
 	case RDT_RESOURCE_PERF_PKG:
 		return RFTYPE_RES_PERF_PKG;
 	}
@@ -4510,7 +4514,8 @@ static int rdtgroup_init_alloc(struct rdtgroup *rdtgrp)
 		r = f->res;
 		for_each_enabled_ctrl(ctrl, r) {
 			if (r->rid == RDT_RESOURCE_MBA ||
-			    r->rid == RDT_RESOURCE_SMBA) {
+			    r->rid == RDT_RESOURCE_SMBA ||
+			    r->rid == RDT_RESOURCE_MB_NODE) {
 				rdtgroup_init_mba(r, ctrl, rdtgrp->closid);
 			} else {
 				if (ctrl->type != RESCTRL_CTRL_BITMAP) {
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 71f4a515126d..1b3382041bdc 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -79,6 +79,7 @@ enum resctrl_res_level {
 	RDT_RESOURCE_L2,
 	RDT_RESOURCE_MBA,
 	RDT_RESOURCE_SMBA,
+	RDT_RESOURCE_MB_NODE,
 	RDT_RESOURCE_PERF_PKG,
 	RDT_RESOURCE_LAST = RDT_RESOURCE_PERF_PKG
 };
@@ -402,6 +403,7 @@ struct resctrl_mon {
  *				resource name only.
  * @RESCTRL_CTRL_NAME_MIN:	"MIN"
  * @RESCTRL_CTRL_NAME_MAX:	"MAX"
+ * @RESCTRL_CTRL_NAME_WGHT:	"WGHT"
  * @RESCTRL_CTRL_NAME_REGION0_MIN:	"REGION0_MIN"
  * @RESCTRL_CTRL_NAME_REGION0_MAX:	"REGION0_MAX"
  */
@@ -409,6 +411,7 @@ enum resctrl_ctrl_name {
 	RESCTRL_CTRL_NAME_DEF,
 	RESCTRL_CTRL_NAME_MIN,
 	RESCTRL_CTRL_NAME_MAX,
+	RESCTRL_CTRL_NAME_WGHT,
 	RESCTRL_CTRL_NAME_REGION0_MIN,
 	RESCTRL_CTRL_NAME_REGION0_MAX,
 	RESCTRL_CTRL_NAME_LAST = RESCTRL_CTRL_NAME_REGION0_MAX

Thanks,
Drew

[1] https://github.com/tt-fustini/linux/tree/cbqri-controls-rfc-v3-mb-node
[2] https://github.com/tt-fustini/qemu/tree/riscv-rqsc
[3] Kernel is riscv defconfig plus CONFIG_RISCV_ISA_SSQOSID=y,
    CONFIG_RESCTRL_FS=y and CONFIG_NUMA=y. QEMU command line:

  qemu-system-riscv64 \
        -M virt,pflash0=pflash0,pflash1=pflash1,aia=aplic-imsic,smp-cache.0.cache=l1d,smp-cache.0.topology=core,smp-cache.1.cache=l1i,smp-cache.1.topology=core,smp-cache.2.cache=l2,smp-cache.2.topology=cluster,smp-cache.3.cache=l3,smp-cache.3.topology=socket \
        -nographic \
        -m 1G \
        -object memory-backend-ram,id=m0,size=512M \
        -object memory-backend-ram,id=m1,size=512M \
        -numa node,nodeid=0,cpus=0-3,memdev=m0 \
        -numa node,nodeid=1,cpus=4-7,memdev=m1 \
        -smp cpus=8,sockets=1,clusters=2,cores=4,threads=1 \
        -kernel Image \
        -append "root=/dev/vda ro console=ttyS0 rootwait" \
        -blockdev node-name=pflash0,driver=file,read-only=on,filename=RISCV_VIRT_CODE.fd \
        -blockdev node-name=pflash1,driver=file,filename=RISCV_VIRT_VARS.fd \
        -drive if=none,file=rootfs.ext2,format=raw,id=hd0 \
        -device virtio-blk-device,drive=hd0 \
        -device riscv.cbqri.capacity,max_mcids=256,max_rcids=64,ncblks=12,alloc_op_flush_rcid=false,mon_op_config_event=false,mon_op_read_counter=false,mon_evt_id_none=false,mon_evt_id_occupancy=false,mmio_base=0x04820000 \
        -device riscv.cbqri.capacity,max_mcids=256,max_rcids=64,ncblks=12,alloc_op_flush_rcid=false,mon_op_config_event=false,mon_op_read_counter=false,mon_evt_id_none=false,mon_evt_id_occupancy=false,mmio_base=0x04821000 \
        -device riscv.cbqri.capacity,max_mcids=256,max_rcids=64,ncblks=16,cache_level=3,mmio_base=0x0482B000 \
        -device riscv.cbqri.bandwidth,max_mcids=256,max_rcids=64,nbwblks=1024,mrbwb=819,mmio_base=0x04828000 \
        -device riscv.cbqri.bandwidth,max_mcids=256,max_rcids=64,nbwblks=1024,mrbwb=819,node=1,mmio_base=0x04829000
