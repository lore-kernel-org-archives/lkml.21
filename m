Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984555;
	b=1BAp7JSyW+U6q4pGeMbRfq7ZLtdMYlqEoAJ/1azSL/xFHjtv/2TLBmgdV6vs2h+gNhdg
	 qlvZzWe9/O1N+sNksJ+G+sa+ixcO8RBtH4+5lEOt3S2xsL0RdGPk6TgRe70uSpspkyMx+
	 ZIzteoSTL6gURSZCgsN8JULiDVKXfZWkKN8ptQ0f9bC6Wf/zYgZTRkSsMMlT5dGerGLQy
	 I04PLFIL1I7YkxEKCmw4jOJsOOYM3K1QPZqkFlnvzKuIJhIrpvRAyaX3nSoOgZAg4i1Pa
	 TuzVDVVLboHy0CCl37+BoRvBhx8mnketwHLOwXQ6YPQ5JJazNX+kF0pmoxs7f8juxrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/BQgtBkPaS5du2eKYpqS5uhjzFPuHzNbfOpSUjrF5GM=;
	b=UHWM0a+EeetMCbotZrbMfKNV6x8PLgMPeNuQ+KtSw/XIS2VLnZf/uTu/wrKJ9y6+VUaj
	 vku74Mr5ECMbMc2tbByGy5FDocMkg0eXMww1bV7ekChfBy1nQZsAok3ZERD4OCnhy3dy4
	 tuSKznu0xcOeg8r+lMxOU4k4oQKyDj2vrffUVCJY7Bela7G/0GL8DvnhRPOJsQ8sxFuNd
	 xeRGb6Cs+nNhd/84pMLkTeeWUT0ZFALOTEk+GQPlNvbQXk/svppPv7U31hRedDqcALxPQ
	 TsIt1zJdSIp0+tMS6u4QptAySzhs5c3Gio+e5nstslu6RlEwDMjXhVEha8/Ef6iq78g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FvTA+/05";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AAFF606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AAFF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FvTA+/05
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5adf7eacdso462650c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 12:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795984554; x=1796589354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/BQgtBkPaS5du2eKYpqS5uhjzFPuHzNbfOpSUjrF5GM=;
        b=FvTA+/05w6BC7sL7gm+dEZ/yDxSQsrEsRt+msqtvcEvHM7GH0bOIkRnGjv+Dh/SkCl
         3Hpe4ctD8Olpy3qMDIoD53n/z20QkDEpZ+QPRlqq+/qiOysGhkwE3/LSe6j6VU2sDqqE
         bN7qp6HldjaEpk2iiIWEebiGi+0M/FznF1OiCNZNXkWkvimRe+FengKAaqVnbYE6JiUm
         FQLWF7TiUfMMv34aXtswYz+wpb0SDBBMLvW56GSdkJNVlPSm4yH0GYQ4qFSUs8Qz7uiw
         xXEKyiOromMfiBkBANIQe3MV6b4cO/aox+ZNQ+yeIbIHgBspVsx9iWvDgctqv1sDVrVE
         ZJCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795984554; x=1796589354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/BQgtBkPaS5du2eKYpqS5uhjzFPuHzNbfOpSUjrF5GM=;
        b=Sw/qcCgACAHSGooboI4QESluK9MOrpRt0e7olKK5SaLan8YycHM6SrKxQFtr69/egu
         IF7FS/xUZhekjjDHr+BsLloRcnrQY604it1meF03FJcFBGMJmryEBt7lMkk8HwEFpZoc
         rVoEvHoxl5x1AVV7+PwxK0yenOcBV9Cdk66ienSiq5W73FHZowIGFWrm2qVFmMW+1WxF
         MHlWaNje8+zvnUReUXZsCkLXYzeU6g1B+tf0CNLyKzM4688TFjjMuJlk0dcmoLqHftBk
         D+eDRLO+S3/B1ZFONB2uyCjxz7AdDkHGRyGv0aNRnGVaIuUQVnxkH8QYbir9YFc7/RHp
         f0Jg==
X-Forwarded-Encrypted: i=1; AL+hErE+w+244WXpsO/KodI8ExaqJt8flLF4XT2gg5p26/8s1s4KqFAL/aYKlgVdpBOfwMlWQKAp+EHAzLpou0I=@vger.kernel.org
X-Gm-Message-State: APuU4Z80HlXKNhdh/9oSH7FTcyRVArLzIiC3HFP1itJ5wIQnY6NDm0e2
	LOA9tw1TBenaJYPjRoS4ivkqB6QvCb4+MQAqeYIwQNF5PPhZ6G1WwAcn
X-Gm-Gg: AZFdTZe+0zuCcABKnlrRdA+iHyi/kgQMr9c12I7odIS79wEKdvAyOoDc9e7TAOxLISD
	/3qqWRAe4D4lplQIr+sH31KGUphkE5I+yF+XuSUHCh6gmPSq0ldpYJX2lQqIQjiIPy5dQvTp/DP
	ACYcLMn7GbnbnufbeRNadfZcjhB87TDUGKL7ke4z3cvN84e5UXrEO0X0r2X0b/g7iZHUUdW2gxG
	wmCRVHfTfpgmN+OLa27l2OaMlCs3MSKR4n74Dq1XWLHHPmad/5PSEcjXl1Rkf2f7rS4FVqmYYTh
	H+Z1jtRNbDWwiukLgql9DUZI+E4X0dFMhB/I3bxELehL/miFE9LBF7Ag6kDafOw7uzQvha/4Y4d
	r10puB80wDuWdqNpFfRHB8U9JHkQwSuEX7o+lS95uzP5oGVYQMnjNoQwzHe9OKEYYvF7BefEF1O
	I2nf1MEpQz25pOIqkVK9/LQnP/TgdGIIc6pQ6oyc3872nShAASqpu6Dxq1l+bKlanR2AzmNS/mz
	FMAo3pyYK5ygjx+jx4cWYz64zKpF/XTg7TmYTVmxz3D5iigUhXVW2z390JtB/77Oh838M+hhsCo
	DZZvKvSufxW4C8VYPOnxbQZNMlZlixoj6xc8BWw9IqUcNqG0o6ImI6acmAPEAA0QbK9/qx/SWWk
	/gp272cMfp/cghLOHwBWugzuVX7EtRq6uAy3WqHcDmcysbdvm32UIZvGc6id4AVa6bglx8ebKVG
	VuoI3l0JX2gD2K39gPMPjshFqrqvanxSbngUOa4gHKPQ==
X-Received: by 2002:a05:7022:b051:20b0:1b4:e533:ff50 with SMTP id a92af1059eb24-1b556912ca9mr34069316c88.40.1795984554451;
        Sun, 29 Nov 2026 12:35:54 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm72764402c88.12.2026.11.29.12.35.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 12:35:53 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] platform/x86/intel-uncore-freq: Fix error handling
Date: Mon, 30 Nov 2026 02:05:47 +0530
Message-ID: <20261129203547.952336-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129194445.2805447-1-srinivas.pandruvada@linux.intel.com>
References: <20261129194445.2805447-1-srinivas.pandruvada@linux.intel.com>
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

On Sun, Nov 29, 2026 at 11:44:43AM -0800, Srinivas Pandruvada wrote:
> v2:
>  In patch 2/2: Use scoped guard
>
> Didn't use Tested-by: Arnav Kapoor <kapoorarnav43@gmail.com>
> as there is code change.

Re-tested v2 the same way as v1 on a Tiger Lake laptop (MSR driver):
no hangs or dmesg issues. The TPMI change is build-tested only.

Tested-by: Arnav Kapoor <kapoorarnav43@gmail.com>

Thanks,
Arnav
