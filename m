Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798173734;
	b=lMHOjB+2dpvLKLV+unMDwQGsQQV6dVOaK3AdmB24mAGG+mJbFgJddalDkkpc31YGcjrE
	 davoOOayGwoqonKIDAX7uf0mu408RQIZTPcI/WfUHWRDD8/qH3LwJYhFvqV6hJ75EP+hk
	 BU1p9d4e/lURZoq+W2+T+pNqtqnUbqLFFdq/DFyPIvF2+XygRpBp5+eA04NrM8ve5FkpG
	 EEVIc1wAO4Ym91YZ39ZFYBhnQbqbliBPS/2ZyYcnD2J8rUwF1PTy/fyQPnYjKfLlXZyUP
	 h9Q2DrNYNpPZ8fnA5TGQI/IUTtRIloGc+IR2BTTNHDr92vGypp5hpb7/TUjL2FoXT1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:In-Reply-To:X-Original-From:From:User-Agent:References:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=n7gk8ZyYQpholxuh3dIlBHgj55sPaS0tqUSScmXqy+M=;
	b=vGyXGt1w0FHtWKgkHL7V8YjzrPWffN3z2BXF5aioGGPc6VV2HzIKlVDeLIDWammkr50i
	 VPgV8IOKCRsBeiZJ8hyM44g8ofQctcHatTZMx1PHQ1R1ynAknUPEGOJDGnezCISprkQsH
	 B3+jVWUDONpaC+xs7IfyDsqC/2Z49GZtVzfDpWuUvYXK4Id0KTXp7qqL+Sk9SYmaCf9B4
	 j1CgJqzpL9RMGltmDHbdYVi9ERrAFyEZDwxsRmS6Dzd7ZHfHE/B4tdeL0Cso+C6v8m535
	 4oLfve7OVzWtKEH4c22zZGANn7AA2/kDkDsIXyolMa79c3Fhc2hR3cDPfzzMHM+S/ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=eOPZg7hK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A54606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=eOPZg7hK
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b9149a795dso29588927b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:42:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798173732; cv=none;
        d=google.com; s=arc-20260327;
        b=TKiWN8n33fzCjEJ0JiX9PKDcpbCUFCmOyMhufvadiMNt2sTf0apzNvkTFfqPMTm2Pt
         IAhiGmzZ6eATcJ6ymM5B4OGF9nOXZFyEy2IDvdo9ydbxavojyGyzzQHvkWuaejQDVc78
         llnBdCoQbJ7tJnIvPuZMBaLfTdlrRB76ST9xlzFjA8/UxuFZWaiLuVhSV3H8Sen0RpZc
         ZUF2VzofpAI/t8DlwBfueZfEera7QHK0xj0uPAJUX0zDO6O1H64lMtKMKbDcWirqa247
         i9hAe+boe9E5GGO0ezY/K+9tdwsMTJQEoOZGmS8ddaMZTErK6n5y0VAonCzd9kRASwVb
         gDnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:user-agent:from
         :in-reply-to:mime-version:dkim-signature;
        bh=n7gk8ZyYQpholxuh3dIlBHgj55sPaS0tqUSScmXqy+M=;
        fh=2ANtiKbR8DeWlbM1ehq8EzDhW8aLhwT/Jj8cn5YfZXk=;
        b=aomE2reHCgXX/SlClBG9gwE5CgAFY6GURe/2EZD7uayhP2lSyOICmBDy+SICZejvmy
         6Q82NgA7XLt8iEWTnZJ06ZvRewpHVFyQ5LJ+PqJ4rhAcsrVLfOuwMTBzHL8vOO0DnhWq
         MZmAiXTwaq6rMQ6itQb/ux7oDbwDy9y7u0oSXZ7gqi+rmYfYrU3JWheat3ivrGJnzvTF
         p3st2FmJxabcwOG0BmGy+xSKuhpirNZabuH4zA9qB5Ge2pY+B/ckzUXR2FaDLiGclSJg
         CgjjgKK1iCpxyAwLliM+DSbqa7ceWdbxw0Dq3c2y7hBlpi9YVjXuw9Wgp9Vt3RLW6YLt
         ba+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798173732; x=1798778532; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:user-agent
         :from:in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n7gk8ZyYQpholxuh3dIlBHgj55sPaS0tqUSScmXqy+M=;
        b=eOPZg7hKyvwxfMJG/njyEeoy607HNYrjFsykbYFwsEfNz9/r9nG3J/4RtMIhk/Qewi
         WpiCUH9/JubINgDKQy9BcTJaB8q6qM902LaqfV5iZDpJtCh6fWIiWY+7DX4fuxqwCw4p
         6B4tFCA+UwhhiX0+vr3SWi38v2r2NWJQjEPzE7/CdeR+hYzTOmmopJus2+NIas1DNXh4
         EGMZX1guaelswrivVc1kFpIEvozTaKPuDA/kOGNz18IxdIuF0cmaoJZX6j3xCk5+zgQA
         BlvIkSbOwf5U4JA2OZSzfDLc/wQ5tVckY/5glvlXta4J8GkPcEuIgxvrqOSfbSPmqTis
         9MJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173732; x=1798778532;
        h=content-type:cc:to:subject:message-id:date:references:user-agent
         :from:in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n7gk8ZyYQpholxuh3dIlBHgj55sPaS0tqUSScmXqy+M=;
        b=P8YVP2AjiRfFh44T8AZdN8nIW2HbyN8C7OOFm2u+B3CFHZOy9ZOjiq9APH046j+6Ct
         +aRle4gOEmTBNUuuCM3znTygjPJP1yLD8xTw5SgpJMpIPjWo57E0svPiL2MR/enT5vmp
         1+QMpgpn3bVp78DVNLTZpHZZ67NpbUT6eB06U28NcI8lhLLUh9IlyJFNRhs2DtASZ3Hc
         KBUaanNs0NMQw8s83T3M/MntoisOrw7f8cgqk7Giq32jwDja3qyNR8GT9dJT7ojgzTsy
         jJV5ztzxO9/fFw3+upYgT0penwLxUVXh7iwKqXHsO35ClgY9suJrN2GezeEjbZR3C5tm
         CUKg==
X-Forwarded-Encrypted: i=1; AL+hErFYqH9yD9s03dXlYU1jclTgE4tORZykXgfJl8i3MjH5uIiiWa1apJUNPgqkGbcgP/Ir/ol6LNXB53i9TY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGh3bzSYkHc7bsjVCZ5HDtxA1g4S3ayfM3VGF28pNCJcEfxexLc
	YTCWsrc1mQvR43QRBCPttkr1BZig0kmxbO1oCpp6n0oF8XFR/9SMXcjX6MfWIRZC/hGOxfUSIPf
	tFqNZdQgbIyehfLMbsOdaGdVmPJeN59rSd3WDjTLciyxxA6Laj9xV
X-Gm-Gg: AZFdTZcPmKswcgsfAL1NeEN3H+BQWf3KtwW4XgckMmaNZJZnrna1o6ahSX8fJszCJvw
	fRc7XNC2bCPNmoFvpkZqLUtiTKcnVOzzfK0DneH+FKnqRvmV3zhvnrdTBDCNrq5lmdbzZCBlM5d
	qimWM16gk0KyrKdCjcikhiWj9mutkUfkv6cjcpjZy9Mqh4l0KY/U2dvtzxXQU6VKMfKJ1kn2bZv
	3XQvLBwTcCnlX/Iji+hyFpanzen779MoYLBGR1ehVoStc1sanMGwVmi4CoxGQ+EjOof3h1XPSYW
	XT5C/JrRydwMXF17/1wd0EhILzo2HYifLVy3slDGqN8BR49lKlHPMaSlDukFEtUzNIAQTCFhGnH
	ODmhDyU+ORE11r3+JUTAeDoXMEC9K+vYo15o/JG1SRIUn686L8SMXTPD2XZFVoIpbHpOZavZtLh
	18DA==
X-Received: by 2002:a05:690c:6d84:b0:8b4:cd96:e2e1 with SMTP id
 00721157ae682-8b91913da69mr35142037b3.3.1798173732037; Thu, 24 Dec 2026
 20:42:12 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 24 Dec 2026 23:42:11 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261225112620890x98Udt9o-aXVkltI85Ttz@zte.com.cn>
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
User-Agent: Mozilla Thunderbird
References: <20261225112620890x98Udt9o-aXVkltI85Ttz@zte.com.cn>
Date: Thu, 24 Dec 2026 23:42:11 -0500
X-Gm-Features: Aa3M54rZc9RDLkdB4-zqLsxOVWG4WPk7UmJ2BLqtlU-NEMEK7zzdagqYL1GCaQI
Message-ID: <CACnXVnc+UYAzmA8BVLh0-yOv_tWiZyVXabMd=uQDBXgQcD=VTg@mail.gmail.com>
Subject: Re: [PATCH v3] iommu/riscv: Use 32-bit MMIO accesses for 64-bit registers
To: zhang.cheng35@zte.com.cn
Cc: guoren@kernel.org, robin.murphy@arm.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	david.laight.linux@gmail.com, wangruikang@iscas.ac.cn, zong.li@sifive.com, 
	cuiyunhui@bytedance.com, yuanzhu@bytedance.com, iommu@lists.linux.dev, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	tomasz.jeznach@linux.dev, joro@8bytes.org, will@kernel.org, 
	zhu.chaomin@sanechips.com.cn, li.hao305@sanechips.com.cn, 
	wu.yong11@sanechips.com.cn, tan.hu@zte.com.cn, jia.yunxiang@zte.com.cn, 
	dai.hualiang@zte.com.cn, liu.wenhong35@zte.com.cn, xue.lei1@zte.com.cn, 
	jin.qi@zte.com.cn, liu.qingtao2@zte.com.cn, ye.zhihao1@zte.com.cn, 
	lv.yating@zte.com.cn, he.yilin@zte.com.cn, song.yuna@zte.com.cn
Content-Type: text/plain; charset="UTF-8"

Hi Cheng,

Thanks for your feedback.

> Why does the patch remove 64-bit access ? We suggest that adding two 32-bit
> accesses support as an optional workaround while preserving the existing 64-bit
> access, rather than removing them.
>
The ratified RISC-V IOMMU specification [1] is the authoritative source
of architectural requirements and should take precedence over any
subsequent interpretations.

Chapter 6 explicitly states:

 > Whether an 8-byte access to an IOMMU register is single-copy atomic is
 > UNSPECIFIED.

Section 7.1 also explicitly permits software to access 64-bit registers
using 32-bit accesses. As Ved pointed out in [2], the choice of access
width belongs to software.

 From a driver perspective, correctness must take precedence over potential
performance optimizations. The generic driver should remain correct under
the minimum guarantees provided by the ratified specification.

 > The two 32-bit accesses should be a KCONFIG option or vendor specific
 > switch. ARM added a workaround for two 32-bit accesses rather than
 > removing native 64-bit access [3].

The ARM example you referenced addresses a specific hardware erratum.

I would also like to clarify that this patch adopts an access mechanism
explicitly defined by the ratified specification. I therefore do not
consider it an erratum workaround.

We have already discussed this extensively in previous review rounds
[4][5]. In fact, my v1 patch included the Kconfig option you suggested.
It was subsequently dropped following community feedback in favor of a
common access mechanism suitable for a generic kernel.

As previously discussed, the affected registers are primarily accessed
during initialization and configuration, outside performance-critical
paths.

Given this, what concrete benefit would justify maintaining two separate
MMIO access paths in the generic driver?

If you have observed any functional or performance regressions with v3,
please share your comparative test results.

I believe the current approach provides a reasonable compatibility
baseline for the generic driver. You are certainly welcome to submit a
follow-up optimization for native 64-bit accesses on top of this
baseline if there is a measurable benefit on your hardware.

[1] https://docs.riscv.org/reference/iommu/
[2]
https://github.com/riscv-non-isa/riscv-iommu/issues/765#issuecomment-4742941894
[3] https://lore.kernel.org/all/20200715070649.18733-3-tn@semihalf.com/
[4]
https://lore.kernel.org/linux-riscv/20260615064855.90316-1-zhangzhanpeng.jasper@bytedance.com/T/
[5]
https://lore.kernel.org/linux-riscv/20260713122903.9458-1-zhangzhanpeng.jasper@bytedance.com/T/

Regards,
Zhanpeng
