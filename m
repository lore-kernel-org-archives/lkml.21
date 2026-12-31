Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740369;
	b=rPEKLdSXeHIH/FafuEc0/56/cLmWD4fvyXZerxxYAW1KpUwnBLYCMAOvgkrzWAU97G3r
	 V37clUTRJ5TwJ7/li3y/MZutunRx5Lx58bqPA6mLZCYVktYw36wf/zTVu08Deyzqenzu5
	 +ZRC2jvCTc5boUPajUW/G9BJpFoa+z4kHNjHf44HC/ocZDxSYy0ujBVFrs62WBnpR0I4/
	 +Am6F1EX5Gin3HA9uoVS8esUNiY0cCl3KsVG2BsompNa4PMuiX3ldhnpBl4HLpOkLuZNS
	 ek6/p+8lyjrOYc2rNIgPQvNwwrU/PIhtN1clAH+QLvdUFJe46OP6YlQsOvQYpuYWAYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:Message-ID;
	bh=XsZrRQO5w33f94KuIokwNFrZ4JHnmXT7oMbqd+MpN7g=;
	b=lHAcd0Mt2Ci6Zac+EZTggrc8fVGdoGsMjMCDbnsBqUZGa7OQQ462CxmM1v0JTz3n3Pfo
	 VPFRVuWvPX3jXza337/ULl4IkTnZ1rkhqmWCXCEhuS3N2z/8GaVPqg7jTpG+ckYUgz0p9
	 HPCIY42cTNa09JTwDFaBRCcQU4E41G5HqrlX8U49vnkQquZWYueaBMMEurnEZ2T7EkD8S
	 dqTiGMZezqvrhzXfqsRyXCsUqIxTu5i55JehFRhHxXHdjgGcA66Df7EuzJsrkgCASbTrV
	 1O4apqEalAnA5Rv+665CROplZt0bFf9e28UbT1Nb5y94vafXYaZQNDDyuCK+TItoVUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eLTqeCu2;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B92D606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 18:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B92D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eLTqeCu2
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-926854129c9so30116146d6.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798740368; x=1799345168; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XsZrRQO5w33f94KuIokwNFrZ4JHnmXT7oMbqd+MpN7g=;
        b=eLTqeCu25sS6HaJ0po5m/rOUP6LMq16cTQ1miEgOtxU++f+BBT/+cHXOwpCNvq/bnU
         nsAuiez/3kmbSeAAC+uZfZwl2e844GAHgHskIa+hlLJTh9Jpbdp1WvcVbJeVK7d2wSgG
         m6edFk1Tmndp3CWxV9QXHSNkVOVfKVK1JXRj0BXSx0D0E2weird3n+TXzyu4eFn+cFFb
         FA2CxFDfetyceOFhSRb5nRyRSy8sfjjlgHRATOd6ONKcWk21q82f/ThZ8ivS4OBkGseg
         tlalupi/5KhhYhFi0tm/vXZDFbvWg+LbWWEyMx9Y6+nPUar8H7CdIZp2DCoi2e1VODuY
         a4/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798740368; x=1799345168;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XsZrRQO5w33f94KuIokwNFrZ4JHnmXT7oMbqd+MpN7g=;
        b=eWEvtE4F1z7KBv5ivKfbvRdebjOpqrr7Caiej5EjVbdDVJpu1ntA0TGO5xHeD+jocF
         H7E34dCOJfHA1Q+TmnC9lZB+zH6ZwAlqzRybSIBZJ8FxDSllPZL15j3z3oux/HV2tFMX
         QC72Bl+V4u2mZcDdCq0kxzUeKzA2cxdXL7lupyk6cUN06tt7bjWt6KW84lCTKrn2jmmo
         f4fMpejiy/Aw3USFDMdvHtB//T4zLs+UPQU3BpMNcE/FbCjGaCUsgPCn+bLInrvQO2WZ
         +0jjnTYeV+FmjLkfN8tImyojVGviSxGqs2uR8e62ML80SK0mgwfs0fvBvYiK3NpWP17I
         uBLw==
X-Forwarded-Encrypted: i=1; AL+hErED2iIkHA8JRFVjjNO9IuNTyUCXk5POsUOwJxXWN3PlvA4+/GEIXsWkxPjYno0YFHj5SXLyDZkYwcKBU8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIPMRuMOCRDA8DxpY2kKs6CqgD8WnBDMKlgnTPHDG2wPzcC+QF
	pb3qS6HAdbDRQ6MoBYanrKjl+aMjCkTgCezuqxNSyYW2i6tQhHVwTip0
X-Gm-Gg: AZFdTZfQuil7oAsA9sMiJ0YUVkz9LchU5yHl/h8+ABB5L92BuJu1Y097eKYyF070kte
	Ucu9ixACEiQ7CDKDrfCvhVt7rYPyln81RtJkqE5FlwBnGygH3rjSTjkWIBCTIgCqVIvn0QCopqN
	5/qI91FQBYEW2fnFrtlX8I/BiOKL/T2mf8V1cvSEax9YSp4DIx8X/kJCZj75wKbh10TbZNoDF4l
	eGs5JYsuYpjhr4u2cbl/KxRkNNS7aXdgBWKR+uk67aeBhZz7kDADrhFrjTKpAO4Vz0ODRoHDYc0
	VHg6iWN33E3S00LGkvIkUIw1okGtGCg+W7eTOQgcSwCk3+BVHLXcJ8r/uGuDLtrW6euRsdBCg9D
	ZZZxuw4D6PeEpYqgrGO3omjHAPVEJEyDwpC4svJ3992EfPO1i27SrND63DC37gNzByfGjt+JL5e
	o3DZ1K8iEDVUCLAsuk/YCis6Yskg66jwhMAoKLIy89jKhxFaEIUGoKzrdg/KGfr48aO2E3hkqkj
	ov95BLzrHgUexROjDQdBFGjd7TlwBE7IxiZAsNQMO2XUQSLrvpINGNLi7Ck/uzbQDsiib7UTxVQ
	wdyd1xIgoKL3b+9FqByTzS5zKBw/zHTheSntohU0UGei3atvlbZnu086J0ftVtzzzigYOV8zFfL
	fsodoz0Q34Ng=
X-Received: by 2002:a05:6214:d05:b0:924:92a8:f755 with SMTP id 6a1803df08f44-9249fd05903mr523794466d6.48.1798740368211;
        Thu, 31 Dec 2026 10:06:08 -0800 (PST)
Received: from [127.0.0.1] ([149.51.52.177])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247e60325dsm300366356d6.28.2026.12.31.10.06.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:06:07 -0800 (PST)
From: Ahmed Al-Mansouri <engineerahmedmansouri@gmail.com>
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net, linux-kernel@vger.kernel.org
In-Reply-To: <179849221233.981.7681965869278950937@gmail.com>
References: <179849221233.981.7681965869278950937@gmail.com>
Subject: Re: [PATCH] jfs: hold LOG_LOCK while walking the log's superblock list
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
Content-Transfer-Encoding: 7bit
Date: Thu, 31 Dec 2026 20:06:07 +0200
Message-ID: <179874036764.973.4695301144162235267@gmail.com>

Tested result for this patch, as promised in the submission.

Control, same tree and same config without the patch: general protection fault
in jfs_flush_journal at 373 s of guest time, RIP jfs_flush_journal+0x54d, with
R15 = 0xdead000000000100 (LIST_POISON1) and KASAN reporting a wild-memory-access
in [0xdead0000000000d8-0xdead0000000000df].

Patched, two independent runs: 2700 s each, zero faults, and the reproducer was
still executing when the soak ended.

All legs: mainline v7.4 at 87b69755cfd30f028f8f8822a7f1ea88036f7d88, KASAN,
PREEMPT full, four CPUs, six processes mounting and unmounting no-integrity
images on their own loop devices with this bug's C reproducer.

Runs: https://github.com/engineerahmedmansouri-cell/fsfuzz/actions/runs/52703537575
