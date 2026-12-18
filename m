Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575161;
	b=dD5I+F74tLFiCuSrhKHlclxaZft3IUk6UWfHFbWGm/EBs5isvM/nJpnnqToSYFQABkJz
	 Y/boBV7ODdcJf27UDrWKUiMpmZwsHgzgCuzqI3oGPaSfKXaGv1c68HD8/fL4GpkAXbGO1
	 SGT310Iy5CRmF4EqIjpH6K1nIQhKbpvsULeLA7HNq6hmv2UscZrkUrnqUT6tFbM9Mv4Yr
	 6bZgFabSsyNsoE+B/cMQWUf+EXod0lpguFSpRr4lRxT2D9O4RlBU61YEt43fRlWNAfOgn
	 RwUkEaMS7tHts9ZoaBD0SMAs0d2q23Ge9a5jeIJEklLl4yqOZVbuw+NTrw2JMEH0rTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w23kxnyml25IkaO99cF3ZMYg4z4uN0RKNWGyNi9vpVA=;
	b=JKIxnNNmUmZ2txUpjO+M2Eow4/Pfez/YfRIH/g16djWqVAXVKKqsG+7VdS1GMuKHty/z
	 YrEY1/Z2THrGfwK0VSs3opzCpRqYtLxi3A/ZSes3L6hhRfrD5tWfBuUAMdzxF+aI1w1Qv
	 7i8XN76Wwfzmh+nG3Bx9B6T7T9i+bIWVLSecOqvCD0mbZbcYGdSPIhfrbUHcj5FOwuKx5
	 45wJ9qukAyn0q+dKPaRCsnTlIx7Ei+O8C0cqbXwG9VOfPghMoX5UhW5mw+g5nvk4x1Th9
	 7cu9BsJmtk7AFhbfHKbq8X2QDDezifHBleydlzbTsG+ZJRp7aYBV34U5Mpz1vLPNQ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHaMCPb4;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFAA2606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFAA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHaMCPb4
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f52b18e736so10736985ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797575160; x=1798179960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w23kxnyml25IkaO99cF3ZMYg4z4uN0RKNWGyNi9vpVA=;
        b=HHaMCPb4xtxL5GhR5Mj6cCIJZMMT7IkQ5Rdw891poOw/NK5fNoi1LfCQ9mGXZFC3AV
         7TePal/fAPksxbh8bM1KWlqpVrDI055LGeUbD+GHjO3zxPI+2VCv5K162lEjjN6tRZ03
         q3fMGgUM+AjJ4R1iUgSFxJi4tnjDZ79s92zTeYKXxID1pFBl5e747Nbao95/Kmcqgv+p
         UTbWBzhdCVhisY3ib0hesnGPp59lvjQ6/GtHpEplQBdzuB67Yo+aF1j+shGV+YSB7Aac
         5tnPDyUUkT+U5j0bxarW4PSC9P8ZVhcjulw59Bi+d79XYFomSWMREylLMA5ee+VQtpkF
         jreg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797575160; x=1798179960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w23kxnyml25IkaO99cF3ZMYg4z4uN0RKNWGyNi9vpVA=;
        b=s908jVWqdIw0IZAVKB/vuDc5Xz6yetbeCjevhQfMW5I4LWfMRj753WpQ5nDaQDoUoQ
         fbabg7ogZdAxFn6ld83FHYaxXFZlilmeAAc4lsTn2fvvvNpHCy91XCQfs0r5IZFSTdwG
         Yi0Z4U1n5X/qm90wN54ZvJfSwP7g+KZLTdB2dV795nb3zVjQqgGg+ZV8lxgVBu7g+h0E
         NAT/ZWLna1Rxweo8jA/lIQEUUWZ2hJC8Hk/TlsAEmQBBI4tR1/rq0Wa2BPg9fNcNS2yI
         WFIm375gPlUiEmejtcS/tbzJEObsivFuf4GRgYHk3WQRHeyGkxpfilxqGfm8bs7vAT2f
         fdAw==
X-Forwarded-Encrypted: i=1; AL+hErFuwGoEtcEpHUP7uAtC0SxYPXxYXSfls41haFQty7/Qrtl71oGHT29UnHqzqRapACJhZs5CeE1ew6t3ThM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+qryXcDRWcLxgEA5Zk+ELNEXWVGoqFGf6d/tT65cSsn2/U92f
	cePceXa0/B9r12gyGLDRwTIu3lCSIFDPfHml8ctT1UXrEpmCh1gwGln1bI170dK3
X-Gm-Gg: AZFdTZc9AHgWIlbqXeUfm5O6ldOMMoBUJK8yEW5upQ5NRpTqcE11Yb0G+OYnEcbdiuG
	2/fyj9db558BDbO+4uU/Kpfd4Tpks1AeeNWgyI7QBL9nE9rVM8RCAytKl072HrmZUBah1ILjkMH
	znCvoVKlHmNuzFkZe4Eyl/f17cZLwmQ9QcNb+Orc6ju0YjJehAsM1b5TDLehYshy0c7wrsEanfo
	nFjl+EsrJHr5ZMd7fE+VxdF7IUsye+mNUgKLGFtzVHiCb4Zo9Vo3jJikhMgD0QSPfD1h3lSB5nn
	kfGF375POZDk182uSxWV3NDJguM617bq2Q320SXT0Y5fRCa+SznGvKGUx+RIiWdSKg5cs+4Bh3V
	VjRkhsClYh2rhHpN3LXDTAjJ7cV8iCS27CF1pf/v3XwInAz4zjvK4fPohsjFMGzfV5vE1w4TDa1
	us4CiRNmFznS+p6PR7wuI6HxzLrCSgottyGYUOTNn4+U1U+tKALx52tiE40cvLmh8TaA3JpC03g
	6GnMgec5HsrQQnoxHj6m3xwyAAaKEERpRmRtYHEnVe1gLro0jRQ9z65bReLzsu+3RYS91hMVuqu
	dxBH90SQn1wpSX6UJmCV9GsbBVavxvNF/wIPNzYyyynJZP3e336KNwM=
X-Received: by 2002:a17:903:240b:b0:2f5:33c2:7d92 with SMTP id d9443c01a7336-2f548cc5073mr39918445ad.34.1797575159786;
        Thu, 17 Dec 2026 22:25:59 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f516ea1829sm77701265ad.1.2026.12.17.22.25.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:25:58 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: Ben Horgan <ben.horgan@arm.com>
Cc: Ping Li <leeonion.muyu@gmail.com>,
	James Morse <james.morse@arm.com>,
	Reinette Chatre <reinette.chatre@intel.com>,
	Fenghua Yu <fenghuay@nvidia.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] arm_mpam: register native MB_L3_MAX control for the MB resource
Date: Fri, 18 Dec 2026 14:25:53 +0800
Message-Id: <20261218062553.2576568-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <b2ad23ed-ab06-4bfb-a916-1454e927fdd4@arm.com>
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

On 16/12/2026 11:01, Ben Horgan wrote:
> The resolution should be dependent on what the hardware on the
> particular platform supports rather than the finest granularity that
> the architecture permits.

Agreed. Your prototype derives it from cmax_wd; for MBW_MAX the
equivalent would be 1 << cprops->bwa_wd. My side should drop
MPAMCFG_MBW_MAX_MAX + 1 and follow that instead.

> The native MB_<>_MAX control can be handled much the same as the
> cache maximum control which I have a prototype of here [1]. (Based
> on Reinette's previous rfc) I'll have a look at rebasing but please
> let me know if you have any comments or concerns with this approach.
>
> [1] https://gitlab.arm.com/linux-arm/linux-bh/-/commit/01eeb5f752e8026dcd8e6b8ecd7c9b7fcaed0de0

Thanks, I went through the prototype. The approach looks good to me.
One small issue in the code: when registering both CMAX and CMIN,
RESCTRL_SCALAR_FLAG_LINEAR is set on mpam_ctrl->r_ctrl.scalar.flags.
Should these be cmax_ctrl and cmin_ctrl respectively?

Registering the cache controls directly in r->controls also looks
simpler than my emulated_by approach. In the RFC version my patches
are based on, native mode is offered when a legacy control has backing
controls in emulated_by. With MAX/MIN directly in r->controls, how is
that relationship established so that native mode is still offered? If
your rebase handles this, the extra backing-control domain handling in
my patch 2 can be dropped.

Finally, the prototype currently covers CMAX/CMIN, but not MBW_MAX or
the corresponding conversion helpers based on bwa_wd. Does your rebase
also cover MB_<>_MAX? If so, I'm happy to drop both of my patches and
help review and test your version instead. If not, I can provide the
MB_MAX part following your cache approach.

Thanks,
Ping
