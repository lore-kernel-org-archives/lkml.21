Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303355;
	b=5EeGRVAheIF70IBuo7ywrN1I+0cLoEu9emY28D0nKSt/z/JyGysEhIaCq9XcrkKIFw7Q
	 xuuzgr2PqSimRZVu0EVCuUZEjsJtwKngCveIHu7m4Hd0KMIwqvLABA2Wp6s1r7rlAWsJH
	 eVB0UMEd2bmDdw6Sbmd8epQFteD6NaKA7MmgAGXmxY6ZADeetlfiZFlwUYwOkQrPrZu6Y
	 74AVVEu/g0rOLFglhtht8gZD7JUbu2IPEpIHOZt9BbCdclAsXFPwXI//sTPlxm477UrQu
	 XoZyO5+Y1c9kPVfWmQDUWON9VFEJdZ0fUnO34XSdYGIueGk6Af7dzFAdu0ygto3ECIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wKw4e6HMu8wY7hU255fzwhlk1bt5p9mE3Vd6hxZYEf8=;
	b=Qlscdoe0QCTwx0yhIoXbKziqtHmWPuV5oSGnc2lcKBMZiQIYO2EQ1sSKoGZqg+3k5liO
	 ZGZmRYVXYey6m9EYtE/goYDxM91ZN/KxE5e4uRi4b8RtKPeHvJLz2oI8DRuYhhx5Wzp/+
	 gqBGMREj4XDQ1UVkDd63eQBAqhp5vU8pI2YXPesVPGP5WU4+Pr+Xp8UIBmiq+8qqkyqcb
	 Zr+pqNIL1VRYyHkdU6d52mpvOori4B9I8mggqRmAzaLDzKKkT2mKweIpKZ6TsqqsZh29n
	 NehfiXJeLCNw6l7zrk6g74NGZRy+xqyZSLpdvE/6uHUDl9n2Jik+OOPvHkozAvscifg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wyAdLjVe;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF9F606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF9F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wyAdLjVe
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f4f5bf835dso2122665ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797303354; x=1797908154; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wKw4e6HMu8wY7hU255fzwhlk1bt5p9mE3Vd6hxZYEf8=;
        b=wyAdLjVelBuVhtiLVDsCtTI8+wPBgTXeAiwmuuYhIdlYfPlr2VyZW0EKfXsAyikg63
         NZhU7epVYqVw1fRqq+H/eT0hu+7i3AjtsdZfcF2h+zgfOD1/ITRnFDglN6zTyQ2Vunrk
         Vg+3g+mr+IrELuEmkDTTpdoxOjnlD6UiFmVw4igEAzzXMf9lk+79KjXPBelTk5VilSC8
         NLPYPstGMQQTmERz8YfMkxa4KeCxUoocvjT1dGddxtSBkQIHfXQHgYcc/TdeTBZwPNAl
         g2rwDFJJNfuYUubP51ugkNBXcYm5A7ML6J5jdmxUSXmYpkgBs45RdC0aOKzytEbobpU1
         Hc0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303354; x=1797908154;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wKw4e6HMu8wY7hU255fzwhlk1bt5p9mE3Vd6hxZYEf8=;
        b=o/KLvw9JR3TCHR2YBqmyFhAnN91BOzdPuVL28sz3Rr+3ciFEbR0mTidbhE6X56LtAp
         IjShTfqJOewiZzoMYJlgafUCwo2K2aE9FpOnCRya0ItGFLvr4erkWKug6sJWhvjUrz5h
         Is3B1C5oFIk05JtbimvUigL4zTusKon8SvEl37nvuyo5lYfwpoUJmRWjPY4lwKeHnyVT
         8pnOUvPOx9CkySMSBcptMyTZj2VHPslafy7PF1o9TP7Mr0ngYsEkehMwegwzTlfs0pz1
         jNNw+PxbWJeRvLE3lxEbxu757Kx+nLNyMXD+p4Qv9ODFmSPdlxiylPN5pZG1WyF94tLE
         r/ag==
X-Forwarded-Encrypted: i=1; AL+hErH1G2CaIvF1nzA4sqJ0Fita4aWHqOCiPkLejTsDpN3oMP+j/2TiM2lS3O0D7NCjtmHtTDL96DPIbcEp6F8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA9s+0H/pJy4NOzq03uoKZT6JXPq+eLv01f33Y0zSFWA3EUHH5
	UI6ZDHK/mDrjt9rLGBsflHXPCYz75V88xRVzCYQiQwo2k/ci75BHa/sc
X-Gm-Gg: AZFdTZd9+I8zMSqQ9W2Wf1/n6mNkJjjREObbjcLFcvO1IEmFkJjgjSCrJE3URMfCYri
	gpOyM8JSjq3olAncXOwiXNf42It2VYkHzYzVmbOp1nZTTRB+LCpTOUlKLRBlfFCqV4+LPwiYujN
	w8GQljqhoes2OYmszQ6WW1nfP9qhL3pXfB7Y+cvvB5hBvyLjYqD01/bIodJqrTPfTue+nRNJpTT
	rTEqj0oJPiWVgmn4G0VgSJnP6CzjwKYPZIO9zF4SnslequqCqG0/n2k8vrB3QwyRdHwkwIilsHE
	JZdi/GyzoEG91tWZGubWyjp79F1tVZTCkKTtU+RMdMWI3VDClv5oXBuUHAtSFR8jTKeuNPAMpzQ
	Q/V54eB+l4DCbiDGd3p5m5RAHdpY223VJ8B5QB2/7Vg2p0jz56J16cpCU/lYzom0bi26t5mYyD5
	/OrUE7jf+dMBTrYtgH9XQ7ejgrQnXQZrfiNdUwiQ8JEBC5yLQo7dC9h/4ZrapMlo1CelBc50vx7
	/0Q0FFRx2kbTnKawaCeEJDjXnu9Zf9VZqcW0iZ4EsrCUTOyX+WYkiwBnftBD7Nlr5V4p77i0LkK
	ccxrj2FzYUtutbw3LQipeSGLQUEgqwM1kA==
X-Received: by 2002:a17:902:db02:b0:2ef:fb5c:36d8 with SMTP id d9443c01a7336-2f5045b2db5mr7025745ad.29.1797303353794;
        Mon, 14 Dec 2026 18:55:53 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e488csm3066095ad.4.2026.12.14.18.55.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:55:53 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: Ben Horgan <ben.horgan@arm.com>
Cc: Ping Li <leeonion.muyu@gmail.com>,
	James Morse <james.morse@arm.com>,
	Reinette Chatre <reinette.chatre@intel.com>,
	Fenghua Yu <fenghuay@nvidia.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: arm_mpam: memory-side bandwidth QoS questions
Date: Tue, 15 Dec 2026 10:55:49 +0800
Message-Id: <20261215025549.104410-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <7370fe25-b780-4468-996c-d5ba7aa2c5a5@arm.com>
References: 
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

Hi Ben,

Thank you very much for the detailed answers - this gives us a clear
picture of where things are heading.

> Hi Ping,
>
> On 09/12/2026 11:32, leeonion.muyu@gmail.com wrote:
> > From: Ping Li <leeonion.muyu@gmail.com>
> > 
> > Hi Ben, Hi James,
> > 
> > Four questions about resctrl's memory bandwidth interfaces and
> > tooling, from a platform we are bringing up with five DSU clusters
> > (each with its own L3) and ten DDR-side QoS MSCs (memory-side).
> > The real DRAM bandwidth is around 600GB/s; each DDR MSC sits on an
> > interconnect port whose theoretical maximum is 512GB/s, and traffic
> > spreads roughly evenly across the ten ports.
> > 
> > 1. MBA granularity through resctrl
> > 
> > MPAM's MBW_MAX is a 16-bit fraction of the bandwidth at the MSC's
> > location, but resctrl's MBA schema is a percentage, so the finest
> > step userspace can express is 1%. On our platform this is coarse in
> > absolute terms: one schemata step fans out to all ten MSCs and
> > represents 1% of each port's theoretical maximum, i.e.
> > 512GB/s * 1% * 10 = 51.2GB/s - about a twelfth of the real
> > bandwidth budget.
> > 
> > We understand the percentage ABI is x86 heritage, and on x86 mba_sc
> > gives userspace an absolute MB/s target by steering the same
> > percentage knob underneath - the driver does not enable it for MPAM
> > today. Is finer granularity, or an absolute bandwidth target, for
> > memory-side resources something that has been discussed or planned?
>
> Finer granularity, yes. Reinette's Generic Schemata Changes[1] introduce a native control mode where the precision is
> that of the hardware. For MPAM the native MB_L3_MAX control will be a more precise version of MB.
>
> For absolute bandwidth there's a series[2] but not sure if this is useful enough to justify inclusion yet. Please let me
> know if you have view.

Next I will try out Reinette's series and Jinjie's series on our
platform. If I have suggestions or questions, I will follow up in
those threads.

>
> > 
> > 2. The MBM overflow worker period
> > 
> > Our monitors are 44-bit. A 31-bit monitor at 10GB/s wraps well
> > within the 1s period, so the worker is clearly needed there. For
> > 44-bit the wrap interval depends on the traffic rate: about 29
> > minutes at 10GB/s, but only ~34s at the 512GB/s port maximum, so
> > the largest safe period has to be derived from the worst case
> > rather than the expected rate - for our hardware that would be
> > ~10s, a 10x improvement rather than 30 minutes. For 63-bit
> > counters, 2^63 bytes is about 200 days even at the port maximum,
> > so the overflow worker cannot serve any purpose. Since the sticky
> > OFLOW_STATUS bit only reports "at least one overflow since the last
> > clear", whatever period is chosen has to stay a safe fraction of
> > the worst-case wrap interval for the counter width.
> > 
> > Is making the overflow worker's period depend on the counter width
> > something you would consider - a longer period for 44-bit monitors,
> > and no worker at all for 63-bit ones?
>
> Hmmm, I'd certainly consider having them off for 63bit monitors. I'm not keen on an automatic lengthening on the period
> for 44-bit monitors although maybe some way of having the user configure the period would be ok. I'm also happy to have
> support for overflow interrupts in the driver with the overflow handler off.

If you are open to it, I would like to propose a small series about
the worker for your review: turning the worker off for 63-bit
monitors, and making the period configurable for 44-bit ones.

On the overflow interrupt: I checked IHI0099B.d, which states
"MPAM MSC support of an MPAM overflow interrupt is OPTIONAL." I also
checked with our design engineers - our hardware does not wire the
monitor overflow out as an interrupt. So the driver would need both
paths: use the interrupt when the firmware declares it, and keep the
worker as the fallback.

>
> > 
> > 3. User-space tooling
> > 
> > On x86, intel-cmt-cat's pqos provides a friendly interface over
> > resctrl: monitoring views per core and per process, and allocation
> > control. 
>
> What's stopping this work on arm64?
>
> On arm64 we are not aware of an equivalent - today we
> > read the mon_data files with scripts. The kernel's resctrl
> > selftests have grown some architecture guards but still assume
> > CLFLUSH and CPUID in places, so they do not run on arm64 as-is
> > either. 
>
> Richard has been doing some work to stop requiring the CLFLUSH and CPUID e.g [3].
>
> Are there plans for user-space tooling for MPAM systems,
> > whether porting the existing tests and tools or something new?
>
> I'm not aware of any non-test tooling plans. It would be good to improve the testing. I intend to do some work in that
> direction but mainly on the kunittest side. There's a lot to do so any help is appreciated. One particular gap in the
> resctrl selftests is testing for the mbm assignment interface.

Thanks. Before our next-generation chips are back, I plan to put
together a user-space tool. I will first look at what exists on the
x86 side, and if the tool turns out to be meaningful I would be
happy to open-source it on GitHub. I am also using the kernel-side
test cases - if I come up with any meaningful additions, I would be
glad to contribute them.

>
> > 
> > 4. Multiple DSUs and multiple DDR MSCs
> > 
> > We currently run a single-DSU, single-DDR-MSC bring-up
> > configuration, which works. From reading the code, as far as we
> > can tell the full topology is not supported today:
> > topology_matches_l3() requires each of a class's components to
> > have the same CPU mask as the corresponding L3, and
> > traffic_matches_l3() requires exactly one L3 for a
> > MPAM_CLASS_MEMORY ("There is more than one L3"). Neither
> > mpam_resctrl_pick_mba() nor mpam_resctrl_pick_counters() then
> > selects the DDR class, so neither the bandwidth limits nor the
> > monitoring would be exposed. We plan to verify this on hardware.
> > 
> > Is a multi-L3 system with memory-side MSCs within the intended
> > scope of MPAM's resctrl support?
>
> Yes but not quite yet. This will come from Fenghua's numa node support [4] which relies on Reinette's generic schemata
> changes[1].

Thank you - I will apply their patches and try them on our platform.

>
>
> [1] https://lore.kernel.org/all/b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com/
> [2] https://lore.kernel.org/all/20261130032447.3400694-1-ruanjinjie@huawei.com/
> [3] https://lore.kernel.org/all/20261114140108.36954-1-icheng@nvidia.com/
> [4] https://lore.kernel.org/all/20261109212427.1409204-1-fenghuay@nvidia.com/
>
> Thanks,
>
> Ben
>
> > 
> > Our understanding of MPAM and resctrl here is still incomplete - if
> > there are holes in the above, please point them out.
> > 
> > Thanks,
> > Ping
>

Finally, thanks again for your patient replies. Our next-generation
products will use MPAM, and it is a pleasure that some of our
internal patches and ideas can be of use to the community.

Merry Christmas in advance!

Thanks,
Ping
