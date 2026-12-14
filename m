Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797232828;
	b=s486k099gHKNe8rIGHP4hL2Neir/Eydscw+i4vUpuDzNxvj2ttQlqfFid5A4+j7arIfS
	 4Hl7Rn5WfzySx/PuYNlxw0lSK5xQN8yIERSBQxBP74803bsMY1ysTRhGW98N1numHh8zN
	 snZGRckXby/F6qJzC5767R1Mvl9QUQ2riKOzsJA8+UQhe+QYd8tzntlTGyNuuwVxI2HJ0
	 2LfAAeuY5G0y15vcVOC36fOpv3Ql8OVX5IEmtX2gao81ZFL2pq5NgLrj+GWmb68oHFk18
	 7MYM3ogxiM0NQ/1ID0fB07xCzVpCBNz61Bd2pngdiz2J3x1+NAw12/W5BPVPXuzF+9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=W7WXWbRndTnmCSgm1vf1pnCAevfHLMCIj8U8F/mG/ec=;
	b=XNvVboBgDmQg0wY5G0xqXGqISKfjpP5NBEBePHBCRiLMGS2bhN1Mzb/UTPJuJ9empYTl
	 k15Sn+cOiAxm3viQLGtBATgrnRnaVbIMBmv4o/8mpuTtQWVnWmijvJM7xp1Cs76QldHta
	 SQevaOZkJ8vDjmiBvGLNTUNGG5ZIUMuZyawuFLNXyssI4sl6vhrp9PBkX0GdAC/oJ4T4X
	 8zoOndCoJGcxZuo8eTl690BwBIaGJk4tvnyXg4UXdRXsYSyKjos2unEx3zavMxUypqaAB
	 pLhd0BWx6PMGNCnFh1Gr2qSiNTArpGbJVg9v/gOPUxHanTwGGR2HNgypbSPZSMXHXLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cCJnb013;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5043A606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5043A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cCJnb013
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4c2da74c0so20360827b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:20:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797232827; cv=none;
        d=google.com; s=arc-20260327;
        b=oJBGC8AKmaHd8THsaDecN/VmNGmTepIDwfnt/FymcBQ4H67uZqQ6UqactauLrWJq8O
         J/NG4bqwtEElJ7Vekcydt2FqBdvxs3/2INynnZarufl87d0MHC6nm81GkC9O7Gc96pV+
         lTL2VBpjJlcrrl4ateb76CUPCTfZtRklZbmSpM3Qr6vXccuFADK2wQAb2YZK8Wq1Y4K2
         PVFWyJW4MBweRl3uvdrN3ou+ezyON+GSGB9NKOz2Hs+1pXe5NoOpsCAx/INAUlnwZ+ud
         1KLPsWG3amSg0ZWPG/UOH4gR05rm/3VyBk5x2Jmgc/lVTbks3iQuZd+k+uZuP9oYNxa4
         h2Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=W7WXWbRndTnmCSgm1vf1pnCAevfHLMCIj8U8F/mG/ec=;
        fh=aN1uRyB1a60zNnhasDi1hgNanyORD9yy8lZy46Q65EM=;
        b=NA0X+9m4r9thCm7bcXOA718kirvoGiRFNpEpNgYVtTrVT54nRpciPJzHF+mRQoFs70
         8Vr+8CSrMKnZIgv5VRaBOugs6uyOD3/CFrMYS21OhlHBdX0pWBlQU6RsJJ9A8ZcZmKPJ
         +V8Y8jHcqbZs/EYJXgPEthHZne7IrtHUH9PY4fP0lAWj7t8kmTcvtPWsZHAVHY1NrQtj
         CkNbiIlK8eBrlVdu/ELbaTEXBYIa0BPx1aTHx42E3Gj5b4OjR+K4uiKrYpR+d9LMHDah
         NLcJjhivkepTMDVUmmO/PUZbR0KD9EEDWNLyKcKDPyWCKf+pmoYX9HQdhdF1N6DaNKtT
         PvaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797232827; x=1797837627; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7WXWbRndTnmCSgm1vf1pnCAevfHLMCIj8U8F/mG/ec=;
        b=cCJnb013Zme22zQXlgnejKJ8faNle51aW7mCDHB1LHAKNIId2tUpzcQkCegR0ByEe3
         6K17H3xfPOaN0d4rhli3Gr4Xejjag/YUGH1Na8ppyBRNPN13SGn5YumHybU90cDyrlf5
         uIdpsrQJMF4/p9GkircgvpKODku6NIYS+9WfRswwscN1thbFKuLcyYGEJlVmzeN5Zfcb
         B9zi6WvZ3YSaVAIfQ6j8OAGPZdmss4kUwdqFzihjVl6Seg9yUUGYLecRKJZ4LyjpyL04
         vjKl8kUIs8JTtHNywL7ZeEKJGbsHOiJXOsCHoCZuLR44sBjuw3Fqg8ddfgG1yXJITPNn
         WJ8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232827; x=1797837627;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W7WXWbRndTnmCSgm1vf1pnCAevfHLMCIj8U8F/mG/ec=;
        b=1aaGqC+o6JX57kKVIolMPHC//pq24njkyNJDVAsAu/2nL8Uv68ZoOqeJ8z2/lry80z
         7KJ+riyJokPIfvvRQsWcnhjgemdTKyjyN5eiNupQXSvjI8NFZOhHmf5ZOgtw/yZkLZ9B
         p8dDs4WcX/eGSbA7WyzYeag+dMIgqy6IwpwMTYVvFaD+pGPHEUIAt8v7ZQXDWHZ8SWUV
         eW31Yh1xJ0t6Kbmhl3/O+U99xd7glXsfajwCwsjw6Je65S5PRrymkVQeanaypF/9jsou
         vElIjWk8NPvB7uYhISXOoLEJjABN+qyEzccP1X1vszMAGysr6GMBvv0/bZxvFWAtwH0h
         799A==
X-Forwarded-Encrypted: i=1; AL+hErEr5OaTNk9tAFw9vWm0D+Oi5ap65iji7AoN7HmLF0ojRQiSjRq1Zq8goznMg/f5ifi222pOwqjZSO+yY5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBuLs24aKpCIGzqk0aDgwcqEYacKaLv4HxzEJdFpVXd0yxJn1A
	2aY/6Q02HVYyjugQ7BntMiO4xnkETGegqzpA/Raglr64GltcLEvpKGisz+xKqoJ6RPiDlPm/kWB
	IZWbJGfiPTlGBczPmOEZW13H3LERaMmV8L0ayXCmC
X-Gm-Gg: AZFdTZeA3GRnSfZGWWBN8lCgcKW50/US6Tjmmx9Z3VnE1lB0JAifj5tnbdJ7DSJk9e3
	7EhCj0s1niSNpSThLppMcCTMgal234NYk44lehM26jd7Ek21TGLxn/VMZiqsA2KxmDpdKQzVCBa
	FMGm/V8XoZSgcdN/0tHBomkufMG+dfaWJhltqQj7Eqmmf45EtKKhF6O9YbsgHriF+Mfdr/jbV6G
	B2/ThFoFh98EvIb5YFXBwCEhiu4Ugsfjpli+WgIVUPFoseBGMV03nkhYwPJlXrunsfJ5apeLFp3
	Bosh/GAJkPyLbXNjLcF6nTVXZivRmhLeXXK10KEvy0dGEXLJcZkiNojKDGqEjld7sPUYFhukjXM
	QS2+LAVYY3L9SPrbjBaClLumTZcsqV+wUHKkkd/36i3G8lBPICWQdj7/nguPjQsqQvG4lKLOf0y
	yn8TMXiQ99pOtwlSNKhr3OBtuuZKZulRU8/W4uIzINS+pd+jupCkNBGvrBZzl9lXC7/JzflFnTs
	OjuMBZDuqbq6SpHM1XOmg410+NmBN91N0ClK1U=
X-Received: by 2002:a05:690e:4806:b0:67d:a750:ef7b with SMTP id
 956f58d0204a3-68067e21da6mr783967d50.132.1797232826797; Sun, 13 Dec 2026
 23:20:26 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 01:20:25 -0600
In-Reply-To: <20261207-opalescent-porcupine-of-pluck-3cfa1c@sudeepholla>
References: <20261205133717.1004788-1-wakel@google.com> <20261207-opalescent-porcupine-of-pluck-3cfa1c@sudeepholla>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Wake Liu <wakel@google.com>
Date: Mon, 14 Dec 2026 01:20:25 -0600
X-Gm-Features: Aa3M54o_n72Mt7wwHvVo0lVvsBRJKOgozlkMHOljeQUxKKj5sl1v5EX5aenBDC4
Message-ID: <CAOcRiAFpLF9Y=OQTPJeDWJTnv6vMjccu8y_LAMvZojiNs3-cSA@mail.gmail.com>
Subject: Re: [PATCH] arch_topology: Always call cpu_smt_set_num_threads() at init
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Yicong Yang <yangyicong@hisilicon.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Pierre Gondois <pierre.gondois@arm.com>, 
	Jonathan Cameron <Jonathan.Cameron@huawei.com>, Hanjun Guo <guohanjun@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sudeep,

On Mon, Dec 07, 2026 at 09:31:45AM +0000, Sudeep Holla wrote:
> I have a series of fixes that addressed a set of issues reported by
> sashiko [1]. Let me know they address the issue you are trying to here.
>
> [1] https://lore.kernel.org/all/20261111100331.2945297-1-sudeep.holla@kernel.org

Thanks for the pointer! Yes, your v4 series (specifically patch 3/4,
"arch_topology: Reset SMT state when topology is unavailable") addresses
the exact issue we hit on arm64 VMs without a DT cpu-map node, and your
series also cleans up the ACPI XArray leak and raw_capacity error path.
Please drop my patch in favor of yours.

One note on urgency: I saw your follow-up asking Greg to queue this for
v7.5. Since this is hitting a real userspace sysfs ABI regression
(/sys/devices/system/cpu/smt/control returning "-1" instead of
"notsupported" and failing LTP sys_cpu_smt01), would it make sense to
queue the series for v7.4 fixes (and stable, given the Fixes tags)
instead of waiting for v7.5?

One minor edge case I noticed while comparing: in init_cpu_topology(),
if both acpi_disabled is true and !of_have_populated_dt(),
parse_acpi_topology() returns 0 and parse_dt_topology() is skipped, so
cpu_smt_set_num_threads() would still not be called. That is unlikely on
real platforms and definitely shouldn't hold up v4, just mentioning it
in case you think it's worth a follow-up.

Thanks,
Wake
