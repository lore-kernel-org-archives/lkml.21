Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671745;
	b=Cr0YUxKXlZ6m2Q9b9uybo6YTV0DAm+2xo3HZZuum91j7A8ZO6CKLbDJNIvCdM3kkpqGW
	 gx5CMtWoxweo4xjLl0GgagWajZlm+UXYq+L4WMlg872Gr7AVobqGpacCMUbqcF3uF4wPG
	 peT5fiYJnI3X3qzEmxNL+eriYAqRlmidGvXiR6wETYVXL8HZr8tl8D4IPHd5k7RDN2ysl
	 2EeiEMaysQYbjsM/l+SA2dwBgWi1brkfjv7RlUynxrP0pmPn4pgEPnxUukNThG/0kVZfJ
	 JQVc7+2S86/5zUDViNzZThcn9q1npERf4MdO3ceXkUuJ9mWF/DhByHgkqnI5+MAJ2qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671745;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=72DlRgSGhbKtEKemOZ6UMYtn6T4DJbrVzCDugsvqoGQ=;
	b=gaPh78cLsTAzClFq0ndcsUIRbhGPMq17+xWEqRoVUydtK6tbT97pyzOOhC5jIig9Qs/H
	 vAogRP696mkZ0Zcwlh7/ytUlube7Kc3qHStIvgKL4J9K0NFxPsn+x8x8cOx2panRXslF2
	 rSFXocmq0wQihly4nx7DgCtkgaL12h4iTT/GWT77ml7Y9f7EIzrQCdHASDRXUFHlEhPck
	 8KfF2UD4vP/jUvcT6n4qk266nIdnNpUJf2/BnXsYaygm5sP2pUh3+Rr2YEOj7soyu4BUG
	 WGYcNw/52XSfLXOeFCFYzeUmunPqZjOyGE5KCQuq4FWbigxiAb1q+hbeh6HgAvCxpag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B7WryLsf;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 376E0606A33B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 376E0606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B7WryLsf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796671745; x=1828207745;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=72DlRgSGhbKtEKemOZ6UMYtn6T4DJbrVzCDugsvqoGQ=;
  b=B7WryLsf6txjAz8mH2MWzuxz90uA29R25m+dFVs3PiOp3X/iK5X2S3XZ
   xve5MwnGx08WfBYCR893q0RpFKEkoeQR61Nbw1nsPnLbkoI1/DHkdXBPs
   m4cXe+pYYIsORthDz0rHI4Tl5n0z7nnNe42vLWYZ/kHJ/zP+ALuWNWkA5
   QKzEXoI/Auy7or4b6MpBTBsT6I+52X4soARw1mQ1LsUbMq+tK6lbFu0aX
   NBuTsthMMW3RuFmAuD59tPSB9Du2Kwsn4co196UauivRYaVTtqS6GXgHN
   UI3gk+JFcHgsfxQW4nto1y97GsL5R0Z2yPCQUTeKQJqevmwT9baBLGUcs
   Q==;
X-CSE-ConnectionGUID: I6LchfA7SVC9PuYPSgwLzA==
X-CSE-MsgGUID: VVkdB0NdR8azeypuj/7A5A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5498200"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5498200"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:29:04 -0800
X-CSE-ConnectionGUID: Im7Ok09mQz2wB4CgHZn9eA==
X-CSE-MsgGUID: pxLT82+xSDCUjPxGaxubpQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14668896"
Received: from unknown (HELO [10.241.243.28]) ([10.241.243.28])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:29:04 -0800
Message-ID: <7d31998db04bde5ef582915a57ae964159ab3352.camel@linux.intel.com>
Subject: Re: [PATCH] sched/topology: Fix sd_share_id of CPUs without a
 cluster domain
From: Tim Chen <tim.c.chen@linux.intel.com>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>, Valentin Schneider
	 <vschneid@redhat.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Vincent Guittot <vincent.guittot@linaro.org>, Juri Lelli
 <juri.lelli@redhat.com>, Dietmar Eggemann	 <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall	 <bsegall@google.com>, Mel
 Gorman <mgorman@suse.de>, K Prateek Nayak	 <kprateek.nayak@amd.com>, Barry
 Song <baohua@kernel.org>, "Gautham R. Shenoy"	 <gautham.shenoy@amd.com>,
 linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 11:29:03 -0800
In-Reply-To: <a1feae41-984c-4db0-8b51-d4df87367e66@inria.fr>
References: <20261204145254.145557-1-keisuke.nishimura@inria.fr>
	 <xhsmh8q21rua4.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
	 <a1feae41-984c-4db0-8b51-d4df87367e66@inria.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.1 (3.58.1-1.fc43) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-07 at 19:31 +0100, Keisuke Nishimura wrote:
> Thank you for your feedback.
>=20
> > >=20
> > > Second, if the L2 cache of a CPU is shared only by SMT siblings, the =
CPU
> > > uses the first CPU in the LLC as sd_share_id, because the cluster dom=
ain
> > > degenerates into the SMT domain. Then, cpus_share_resources() returns
> > > true for two CPUs that do not share an L2.
> > > Consider the situation (e.g., Alder Lake):
> > >=20
> > >    CPU                    0   1   2   3   4   5   6   7
> > >    L2 (hardware)         [------][------][--------------]
> > >    SMT domain            [------][------]
> > >    cluster domain                        [--------------]
> > >    LLC domain            [------------------------------]
> > >    sd_share_id (current)  0   0   0   0   4   4   4   4
> > >    sd_share_id (patch)    0   0   2   2   4   4   4   4
> > >=20
> >=20
> > So I think *not* degeneration the CLUSTER domain wouldn't really be
> > useful/wanted, but what about computing sd_share_id before degeneration=
?
> >=20
> > I can't recall for which issue that was but this isn't the first time I
> > ponder about pre-degeneration computation of topology stuff.
>=20
> That makes sense. I will send a v2 that computes sd_share_id before domai=
n=20
> degeneration.

I think the issue pointed to by Keisuke is valid.

Wonder if the id assignment can be simplified=C2=A0
as below to directly look for domains with CLUSTER and
SMT flags. A relocation of update_top_cache_domain()
before degeneration is then not needed.

Thanks.

Tim

--- a/kernel/sched/topology.c                                              =
                                                                           =
 11:06 [21/1873]
+++ b/kernel/sched/topology.c                                              =
                                                                           =
                 =20
@@ -703,12 +703,10 @@ static void update_top_cache_domain(int              =
                                                                         =
=20
{                                                                          =
                                                                           =
                 =20
  struct sched_domain_shared *sds =3D NULL;                                =
                                                                 =20
  struct sched_domain *sd;                                                 =
                                                                           =
                 =20
- int id =3D cpu; =20
  int size =3D 1;                                                          =
                   =20
                                                                           =
                                                                           =
                 =20
  sd =3D highest_flag_domain(cpu, SD_SHARE_LLC);                           =
                                                                           =
                   =20
  if (sd) {                                                                =
                                                                           =
                 =20
-         id =3D cpumask_first(sched_domain_span(sd));                     =
                                                                           =
             =20
          size =3D cpumask_weight(sched_domain_span(sd));       =20
                                                                           =
                                                                           =
                 =20
          /* If sd_llc exists, sd_llc_shared should exist too. */          =
                                                                           =
                 =20
@@ -720,16 +718,14 @@ static void update_top_cache_domain(int =20
  per_cpu(sd_llc_size, cpu) =3D size;                                      =
                                                                           =
                   =20
  rcu_assign_pointer(per_cpu(sd_llc_shared, cpu), sds);       =20
                                                                           =
                     =20
-       sd =3D lowest_flag_domain(cpu, SD_CLUSTER);                        =
 =20
-       if (sd) =20
-               id =3D cpumask_first(sched_domain_span(sd));               =
                                                                           =
                   =20
-=20
        /*
-        * This assignment should be placed after the sd_llc_id as
-        * we want this id equals to cluster id on cluster machines=20
-        * but equals to LLC id on non-Cluster machines.
+        * CPUs in the same cluster domain use the first CPU of the cluster
+        * as their id. Without a cluster domain, SMT siblings use the firs=
t
+        * CPU of the core, which is the CPU itself when there is no SMT.
         */
-       per_cpu(sd_share_id, cpu) =3D id;
+       sd =3D lowest_flag_domain(cpu, SD_CLUSTER);
+       per_cpu(sd_share_id, cpu) =3D cpumask_first(sd ? sched_domain_span(=
sd) :=20
+                                                      cpu_smt_mask(cpu));

Thanks.

Tim

>=20
> >=20
> > Do you have some sort of topology generator for QEMU? I've been meaning=
 to
> > publish something about debugging topologies via QEMU for ages and have
> > been sitting on a small repo with useful topology descriptions, but kin=
da
> > missed the CLUSTER train and it'd be nice to steal some CLUSTER topolog=
ies
> > for that:
> >=20
> > https://github.com/valschneider/numacyclopedia
> >=20
> > (I started this for NUMA topologies but it's relevant for any topology
> > debugging really)
>=20
> Thank you for sharing this:) Yes, I randomly tested some topologies on Qe=
mu. I=20
> am planning to make the script publicly available soon and will share it =
with=20
> you. For testing CLUSTER topologies on x86, we can use
>=20
> -machine pc,smp-cache.0.cache=3Dl2,smp-cache.0.topology=3Dmodule
> -smp 12,sockets=3D1,modules=3D3,cores=3D2,threads=3D2
>=20
> with CPU hotplug.
>=20
> For more flexible topologies, I have also been using custom Device Trees
> on arm64, e.g.,
>=20
>    qemu-system-aarch64 -M virt,gic-version=3D3 -cpu cortex-a57 -accel=20
> tcg,thread=3Dmulti \
>        -smp 8 -m 512M -dtb rk8.dtb \
>        -kernel arch/arm64/boot/Image -initrd <initrd> \
>        -append "console=3DttyAMA0" -nographic
>=20
> where rk8.dtb is a modified version of the QEMU-generated DTB describing
> the desired CPU and cache topology.
>=20
> Best,
> Keisuke
