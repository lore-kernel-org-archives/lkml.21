Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954187;
	b=H3oIpegmysxuPiYF3BT/x3sYPOvtbTarciyaSATKC463NAaZeLVoF4LfozJVtlsJWD6W
	 ApKA1tGCPxpyDrW3wzmv6Oo0BMY4yOKkaye1Ugzb7Kwb1IPC3wtHMV0Bi4pjOmNDuC2aD
	 ciw3R0IGXKBHsdskLUchho39OBJVzGUR9q1b4RH/gIZXBGLPCHUVu4fLWCit8gEzciq72
	 dh82xOzJPXQGkyH0c5dfPHDs0UZngYebiPZ3wgr4S/NVC3XVIMMzmZwgFQMbFJvPeZACU
	 K0rn4upvtJ0waNZ5GNmHednKD/XI201ARzVrqIuRfADSopkYg7Ouh99t2pggzBWSNzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954187;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=YhfAHKEQ/Ffav4MkJ4bfi0HMNB3QHfBfZ+ZDQr7io2Q=;
	b=i9L8XI7TuzIYA24R3jv4yA8YcvVk1DvKsSaQc2/OsIoIMzUOQJo+JxOZO/kPSYt7HTHl
	 Ql8l9wLU+JiA9WJwL5aFfpiWdlRTaQUY2GO2hvci99a8JO4EK9cYQ+HnSAj+CIC7nZi1T
	 cmqMnNnlLwNwH9RHoyG+wQ0IxFtlQGv+m0yk7Sm7S7A1SOgFP1qMwnKOy9orxuxkcd6A8
	 nb8WWn8M52J5XFKQC96oiMxjcLbu6C2o0t53V9U84ceZn5jBKh6S+5SE19nhT9+HGdg2r
	 oTCkSAprCbtHyeiow8xCCuKn3ubRNowK7V0Lj3kjUiP/gm2DHshDmOFWlPOylAm8qsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UQoAE8wo;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB55606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB55606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UQoAE8wo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796954187; x=1828490187;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=YhfAHKEQ/Ffav4MkJ4bfi0HMNB3QHfBfZ+ZDQr7io2Q=;
  b=UQoAE8woUHm+3tU/XftPL21qjE6nQRLAVHG4tfBDOYUCGgqOh1BFUYJ2
   7XxgXNuGOc6iqPm3GPaCd5R9jjPb1YbEjU3nlprOl0s/U1I/UdRdcCuWo
   zkWX8/CW1crCRiHVgucV6rlI3LKhUTm9FVgA5Jt/3bcNqRcBJJxgV4EGR
   iY3pZSsUo91GQzcFbX6a8bNDGn+Pv04BjAzdwiQjgAPIGPaZ28jpF0/vf
   c4E2QKdTJGinz7FP5pPfQruGUl0WrT4INxhlYD+YJuCk4JaQcoLZdjw7b
   B/PSUCnTRIg8CIo9bbqSYiWvUteBwIEtBktw9DOT54uR1wNo+MvzW+oTI
   Q==;
X-CSE-ConnectionGUID: Qt6KjHXnSpOOOKrxtSTqQQ==
X-CSE-MsgGUID: 1kM7LzZJROyQqaZ5VAiX3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5886090"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5886090"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 17:56:26 -0800
X-CSE-ConnectionGUID: lTlJUNUwQTyKfbcVO/cnrg==
X-CSE-MsgGUID: +c4JiQfGTuy1qIQzqGGS1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15626376"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 17:56:23 -0800
Date: Fri, 11 Dec 2026 09:56:19 +0800
From: kernel test robot <yi1.lai@intel.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Waiman Long <longman@redhat.com>,
	Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>, llvm@lists.linux.dev
Subject: Re: [PATCH v2] locking/rwsem: don't let readers retain the lock past
 a queued writer
Message-ID: <axtYQyrKtNnIyTPK@ly-workstation>
References: <20261126-rwsem-dont-steal-from-queued-writer-v2-1-9772914de49e@kernel.org>
 <202612080935.7463565b-lkp@intel.com>
 <axf1QXPmOhWJg5UA@gremlin>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axf1QXPmOhWJg5UA@gremlin>

On Tue, Dec 08, 2026 at 12:35:54PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Tue, Dec 08, 2026 at 10:57:05AM +0800, kernel test robot wrote:
> >
> > Hello,
> >
> > kernel test robot noticed a 31.0% regression of fxmark.ssd_btrfs_DWAL_128_directio.works/sec on:
> 
> I've tried VERY VERY hard to reproduce this on local hardware and simply cannot.
> 
> So I'm not sure the rwsem is really the cause here.
> 
> Links below 404 though :( which makes that more difficult.
> 
> >
> >
> > commit: 38bd80d9177fe074c62293387f2f284aa306e5e5 ("[PATCH v2] locking/rwsem: don't let readers retain the lock past a queued writer")
> > url: https://github.com/intel-lab-lkp/linux/commits/Lorenzo-Stoakes-ARM/locking-rwsem-don-t-let-readers-retain-the-lock-past-a-queued-writer/20261126-221443
> 
> This URL doesn't work?
> 
> > patch link: https://lore.kernel.org/all/20261126-rwsem-dont-steal-from-queued-writer-v2-1-9772914de49e@kernel.org/
> > patch subject: [PATCH v2] locking/rwsem: don't let readers retain the lock past a queued writer
> >
> > testcase: fxmark
> > config: x86_64-rhel-9.4
> > compiler: gcc-14
> > test machine: 256 threads 4 sockets INTEL(R) XEON(R) PLATINUM 8592+ (Emerald Rapids) with 256G memory
> > parameters:
> >
> > 	nr_threads: 2c
> > 	disk: 1SSD
> > 	media: ssd
> > 	test: DWAL
> > 	fstype: btrfs
> > 	directio: directio
> > 	cpufreq_governor: performance
> >
> >
> > If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
> > | Reported-by: kernel test robot <yi1.lai@intel.com>
> > | Closes: https://lore.kernel.org/oe-lkp/202612080935.7463565b-lkp@intel.com
> >
> >
> > Details are as below:
> > -------------------------------------------------------------------------------------------------->
> >
> >
> > The kernel config and materials to reproduce are available at:
> > https://download.01.org/0day-ci/archive/20261208/202612080935.7463565b-lkp@intel.com
> 
> This 404's :)
> 
> >
> > =========================================================================================
> > compiler/cpufreq_governor/directio/disk/fstype/kconfig/media/nr_threads/rootfs/tbox_group/test/testcase:
> >   gcc-14/performance/directio/1SSD/btrfs/x86_64-rhel-9.4/ssd/2c/debian-13-x86_64-20250902.cgz/lkp-emr-2sp1/DWAL/fxmark
> >
> > commit:
> >   05441d697f ("Merge tag 'cocci-7.4-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/jlawall/linux")
> >   38bd80d917 ("[PATCH v2] locking/rwsem: don't let readers retain the lock past a queued writer")
> >
> > 05441d697f7f9a92 38bd80d9177fe074c62293387f2
> > ---------------- ---------------------------
> >          %stddev     %change         %stddev
> >              \          |                \
> >     441.35 ±  6%     -10.6%     394.54        fxmark.ssd_btrfs_DWAL_128_directio.iowait_sec
> >       6.98 ±  6%     -10.6%       6.24        fxmark.ssd_btrfs_DWAL_128_directio.iowait_util
> >       9.31           -10.3%       8.35 ±  2%  fxmark.ssd_btrfs_DWAL_128_directio.irq_sec
> >       0.15           -10.3%       0.13 ±  2%  fxmark.ssd_btrfs_DWAL_128_directio.irq_util
> >       1.50           -21.4%       1.18        fxmark.ssd_btrfs_DWAL_128_directio.softirq_sec
> >       0.02           -21.4%       0.02        fxmark.ssd_btrfs_DWAL_128_directio.softirq_util
> >    1395077           -31.0%     962636 ±  2%  fxmark.ssd_btrfs_DWAL_128_directio.works
> >      27859           -31.0%      19209 ±  2%  fxmark.ssd_btrfs_DWAL_128_directio.works/sec
> >      32961 ±  5%     -42.5%      18968 ±  7%  fxmark.time.file_system_outputs
> >       8165 ±  5%     -24.5%       6164 ± 12%  fxmark.time.voluntary_context_switches
> 
> The bigger deltas seem scheduling-related?
> 
> The fact that I can't even get this test to even delta on this _at all_ let
> alone this much makes me wonder if there's something else at play here.
> 
> I do note that btrfs seems to be relying on rwsem implementation details
> though (!)- 'The rwsem implementation does opportunistic spinning which
> reduces number of * times the locking task needs to sleep.' - which seems
> to not be a great strategy.
> 
> I expect there's something else going on here though.
> 

Thanks for digging into this and for the detailed response. We will keep
monitoring the results and let you know if the regression persiss or if
we get more data pointing to the root cause.

> --
> Cheers, Lorenzo
