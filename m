Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815935;
	b=Ul/4mBG9/U+4KT8w5oCDHP1rJiaXKbn4l1Fg5Bj9qq8VBWwCDC4E/WrylLGygAzDS+f6
	 d+ZsJWpz1L+JmLdGlc+6Pg0j+aCsS6JKWF4ITVZUXzysPqoW07JuyVVWsJGapPNc/KN0F
	 DJxgqmMBFHtnLv0diVyPW46PTOkRf/FEK8sZbTehS+NsyhUmg16ElMJxvs6N0YJkLW7wZ
	 AmGGkdNCQdM6Hf/A1kxo72pNuGk90HWPrcq4paNxXzY8WEIIZGrvQAgwC2nGUtA8iy8Ip
	 W+oU3uLM/DhS1ii7vfdlAdUcu51Y6mcWbPq3MIyIrXNpzEEFq86haCTCPuemNDtKPBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vFYOaV17q8wRq9AoP8CbTkOFqnK8TYmoMVZcIBGC1FE=;
	b=YmLI65HKQqws2e34v//3s2kUFTqg7IFZXbBjPKB/dg+r0/0gtTvvfaIqhx+s3StErLfr
	 f9sqvButVYe9wxmHf3Mz+kt0U/lvJZ3lj57AvsYTEZ1Cawx5MYjDa5caQQaQ2cavlPtUD
	 1CinBBO1nw4OAAw0N+sOH/K4fYvNNs8AIFGepNYxC4KkwfSnZt0jcMDZtO8mO/l3DHfcW
	 OAQQ0Bf9lhc7vj4wK68wzQbqWn1PWz3PGJ+taIZ4kKBidLl2DH0cutTszW8Mtur4ZjfX9
	 mlLKmM1u2HXUeErDry838Lj+j2bpl9AxBHYgXeJMVPLpzjizB09jfx4ulB2XAn8MGPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOE+9ouQ;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07FEE606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07FEE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOE+9ouQ
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so341134a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815934; x=1797420734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vFYOaV17q8wRq9AoP8CbTkOFqnK8TYmoMVZcIBGC1FE=;
        b=MOE+9ouQ2jaRpsuTH8cDNkes+jOqmhUv5pvSwe98JJgBfy2jmZkpWVpDurwBLikEt/
         oLmHYvwwqFfG+WO9RkHGTNgOVDu4TYiagBtg8HTSOQpZKmoquEkfvnyHof2mQSqdNJRo
         QK3HznEcKzsiP4vBqRXSFv904oREcu350su8NNT0+CvoMnTFh77FtDLb92acyaHId7we
         rw3znh+XBgR6bXMeUIzefb+dPjs+iEPsZuezrnyswkgB90i3A2pfT8JwNH/TNHET/sx0
         yZQpudOToyZj0Im3Ff6rhPmwtO2htS1Cfj+cJR+ahnToO979I8xmjlOeAXU3AhnIrEx7
         O3wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815934; x=1797420734;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vFYOaV17q8wRq9AoP8CbTkOFqnK8TYmoMVZcIBGC1FE=;
        b=UORsqTNuAF+E6PPHoalgOG9ogyGbaFtklUW/SGTB/2lkGqUGts4OcM0k4BCE4LAp0I
         9nYGwPwLysgAcFufryZ5ponFA3WcoXSFq564FSa6ZE+CJ8zv49+ElE9jMvg1xZpncQVB
         7hOwSS+TIxi8iX1NF+DJgR9qsYOjdrq1MUBFa0iiMsVuE2WDL/4Cgqc+hvnVTsUWhu/+
         wRI6hI0hmF3j+4nrECBBVcKeCG2ryw+JXeJYDsV72na3or0Eq9UJIiR/2uOGJfHWviex
         vveJYi4gqHMXWlrY8PZneE7lwXp3FSVfHXXjZf7oM5Vx2A1VUc+k7SZ1RwZW9XYvMO94
         GQWA==
X-Forwarded-Encrypted: i=1; AL+hErHaVpAUmWRcVUtDtv72tJsl/8oqNKpaWKbTynh63sD3ihs5Z6bkpWIEKrfsdA436IZW1s/FsYCZ1w35lP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJyJbPNPy9beOAZWgpd5DZCPWa8qq4XWivg2u/gBsOyCz9bhc/
	WJQFcCeqsROQKaJ51yl5ut5fskfBK+ywU+2FGR9F82tGUri6cFH6OK8opByZulXU
X-Gm-Gg: AZFdTZcNcZivwHkNvh0HN0huT/elMrJo+1w3/T5Szbr5/OHEUTb9wXIcZwlg8IXOozZ
	38CD1/qffmUD7leG0IEHKVuAMvj+r5wzkcC6UDxamsAhfnXB7cp0AHgALLwHD5cy1asitG+hXsk
	nDfT70MVpa6us6Kka/VqFvOp3b5Asw3kb5zQq9dbI931EtzDV9VWJiFOSh4G0HcAaSo0AkglIA4
	HlhnJX7WcNhhqZckfvUzgJ3cRRqPM51nWFt4BIDl2a9EdH5oEtDSLPufRh9d+RaoUiuh8GXkys9
	vm7MgLjc1sTe9oSilPhtwQBEEq33z8wrN++ZaXaJ6VT4LqNMEEf8CupCXgKO/MZBqRwtbUaDxqF
	+DnH+W7pL5s0aCwNgGXUdwsDyuoLPHfCtCrT/7CAsUYP6dEls4kxqfzydcNrTvyXsrbrll1G19Q
	cJakP2xv4am7W40TGwYz51pEmmx85TipHN+732BdnucPb9GF/aKbNf1rckxcdR09FIEsyO6LMSH
	eY7WeLektCZL8cvgz0ciJPLywZw1yNXPgYrXDHlo/trLBfTv9OiQ8KmryTccfEFQNDsk0oOn+2z
	iILI4todL0QH0P9AXJ2g1MMOinztO5Y2xObOX/P4gpu1mrQXYEmeP4g=
X-Received: by 2002:a17:90b:2891:b0:3b3:c3b9:7de6 with SMTP id 98e67ed59e1d1-3b86f6b85b2mr2715392a91.13.1796815934140;
        Wed, 09 Dec 2026 03:32:14 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbcf9asm1837549a91.14.2026.12.09.03.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:32:13 -0800 (PST)
From: leeonion.muyu@gmail.com
To: Ben Horgan <ben.horgan@arm.com>,
	James Morse <james.morse@arm.com>
Cc: Ping Li <leeonion.muyu@gmail.com>,
	Reinette Chatre <reinette.chatre@intel.com>,
	Fenghua Yu <fenghuay@nvidia.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: arm_mpam: memory-side bandwidth QoS questions
Date: Wed,  9 Dec 2026 19:32:08 +0800
Message-Id: <20261209113209.2440430-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Ping Li <leeonion.muyu@gmail.com>

Hi Ben, Hi James,

Four questions about resctrl's memory bandwidth interfaces and
tooling, from a platform we are bringing up with five DSU clusters
(each with its own L3) and ten DDR-side QoS MSCs (memory-side).
The real DRAM bandwidth is around 600GB/s; each DDR MSC sits on an
interconnect port whose theoretical maximum is 512GB/s, and traffic
spreads roughly evenly across the ten ports.

1. MBA granularity through resctrl

MPAM's MBW_MAX is a 16-bit fraction of the bandwidth at the MSC's
location, but resctrl's MBA schema is a percentage, so the finest
step userspace can express is 1%. On our platform this is coarse in
absolute terms: one schemata step fans out to all ten MSCs and
represents 1% of each port's theoretical maximum, i.e.
512GB/s * 1% * 10 = 51.2GB/s - about a twelfth of the real
bandwidth budget.

We understand the percentage ABI is x86 heritage, and on x86 mba_sc
gives userspace an absolute MB/s target by steering the same
percentage knob underneath - the driver does not enable it for MPAM
today. Is finer granularity, or an absolute bandwidth target, for
memory-side resources something that has been discussed or planned?

2. The MBM overflow worker period

Our monitors are 44-bit. A 31-bit monitor at 10GB/s wraps well
within the 1s period, so the worker is clearly needed there. For
44-bit the wrap interval depends on the traffic rate: about 29
minutes at 10GB/s, but only ~34s at the 512GB/s port maximum, so
the largest safe period has to be derived from the worst case
rather than the expected rate - for our hardware that would be
~10s, a 10x improvement rather than 30 minutes. For 63-bit
counters, 2^63 bytes is about 200 days even at the port maximum,
so the overflow worker cannot serve any purpose. Since the sticky
OFLOW_STATUS bit only reports "at least one overflow since the last
clear", whatever period is chosen has to stay a safe fraction of
the worst-case wrap interval for the counter width.

Is making the overflow worker's period depend on the counter width
something you would consider - a longer period for 44-bit monitors,
and no worker at all for 63-bit ones?

3. User-space tooling

On x86, intel-cmt-cat's pqos provides a friendly interface over
resctrl: monitoring views per core and per process, and allocation
control. On arm64 we are not aware of an equivalent - today we
read the mon_data files with scripts. The kernel's resctrl
selftests have grown some architecture guards but still assume
CLFLUSH and CPUID in places, so they do not run on arm64 as-is
either. Are there plans for user-space tooling for MPAM systems,
whether porting the existing tests and tools or something new?

4. Multiple DSUs and multiple DDR MSCs

We currently run a single-DSU, single-DDR-MSC bring-up
configuration, which works. From reading the code, as far as we
can tell the full topology is not supported today:
topology_matches_l3() requires each of a class's components to
have the same CPU mask as the corresponding L3, and
traffic_matches_l3() requires exactly one L3 for a
MPAM_CLASS_MEMORY ("There is more than one L3"). Neither
mpam_resctrl_pick_mba() nor mpam_resctrl_pick_counters() then
selects the DDR class, so neither the bandwidth limits nor the
monitoring would be exposed. We plan to verify this on hardware.

Is a multi-L3 system with memory-side MSCs within the intended
scope of MPAM's resctrl support?

Our understanding of MPAM and resctrl here is still incomplete - if
there are holes in the above, please point them out.

Thanks,
Ping
