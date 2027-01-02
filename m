Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895313;
	b=Fvod+3E7dQyom2MhqjO0EQdBSoa9BGwJnAoAfJg35lcO4GhA60KvUmgslgcs/X6B2Y84
	 qDoPKMtIy93f+3rH34SZ6XUDNatbM0S3Y2QJvP1ZKI7Rsz8AIPvXGaqIEBPXL7CHIyT0Q
	 eP/xuSWUAFT0DdPWBn//R9N29wN7z2P5UKH7eoiGY49LoxRNRbeOUUvkxOHrqsi6+JcZY
	 2ghuXss2ibnCsTtOSYu+X4e9og1V/LeRs5BRzh8E+AzMu29a3Ji8GT00P9V3xOwAQJhyQ
	 3rxl1P2Gfw3h+9f+3sp2k0XFDWFUO6TdPle0Mxdt42fMq8H0BQZZ8ZaOT9P7nnGF8Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3mlBhaah3yIJtBv/dSuyLqH7dFbCydTGV8RwY8G722s=;
	b=gsK/Co2HBkKffAyOC0p9z6dYlxamPfyvB6nIAuVgYhJaz0kj4EDrzE0jJlEx5aM/jq+r
	 ou4kcYX2gMJWpyQJCYbC5KIN5Jxt7sr+iezeW8sMEN0w3T7DTVFKAAWvmYvaBrhmeP9nw
	 OXEZRpW0zV81QOnwxOd9JGBTMRVCRekE/67HoOoa6WiIFcflDs3i67wllhjiwWzauVn21
	 i634ZkUMih/GyFqgnGK4Lvhyc5IP9X8eC6vOBmAC4maI1wkn5Gmjk6K+ye9jRj4f/7kwK
	 jLMyOsbihzJk5XbAKpZu3nWNeZi9/nsCdNeOaBbXJlIrVLhJxYOx8fjZI9rAPKQolnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tvzBFdq;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5016C606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 13:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5016C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tvzBFdq
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8689ad0563bso973323a34.3
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 05:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798895312; x=1799500112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3mlBhaah3yIJtBv/dSuyLqH7dFbCydTGV8RwY8G722s=;
        b=0tvzBFdqayyp/qtRshGXyXFaidMUczCg0VyQzcCsvAKQ0axK/jeotxLspYiTdJHf1i
         DdTJmuoub2LkVtrlroK3NhwHRCLWLZbuCT3LxPbcjleoqLg83uLpSlYKhwG3m2yzEskY
         +jKj1StIq0VRqbKHYbBeilZOjp7agU7gSjm8Po6miozweAz6+hwECXvWSayUsG2CN9Op
         TUUAeJaZQlwl8xz4SBgKczDqZHyrN27fPWP6Qh6CJPdlLQt73kX78RtF6jvSrZA2QxM9
         pFNiqwUj8fWQZPkpWWGRKj8RFXMlpOK+bFVn5jTlM/SM9oyGmQaVLO/wp0yt3DCxaRnr
         0hjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798895312; x=1799500112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3mlBhaah3yIJtBv/dSuyLqH7dFbCydTGV8RwY8G722s=;
        b=tDv7376Mj0UXATppfLdcXw1V9gX/3DQ50Ya2HiDNpgszeBH2ebPVk2bBQuivj+NMu7
         6pCt6p/oRmT3f9H4a3BRHQ+0okdg8i3uGijmu4+mqsUYbfG7eWExTbCadA1jwRLLxRTw
         35/5LlIh5mynSlbUNag++5P+NMVAM9avj7e86BOAE0DVcNEj7lRl+KbgitgOkCJs/OUr
         xEjvoduHOsMQAIXFw/o92u9cL5j/FDtUe0h0RD9Rwsdvg+kcKmzvbT7QPeGbIsC3CHLG
         gVv5c+qWY93mzMfBtuyy4QqAnnElT4m18+7MVrtuKCq8jT4ADPv4W+8VvAxmiL1oGTxT
         tIpw==
X-Forwarded-Encrypted: i=1; AL+hErGdi6Q3y9HiFTpwyKUzFQfYNaWZmPoyiM3yvrjTy91KDd3TetKvkwSqfjqYYg8y/ZLrc2sLA8Mihx3BsFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVGYsn8ZMRAnjOsXd2gownGB7vZ2dUe1j6ADyR4glhaNh7Zx2C
	Wa97futH0G8XyEqUu/05euySypo07yIje5GoxRJjpPJCi5ajFShpfnte
X-Gm-Gg: AZFdTZcotmxVEUOJI4ruoh/3Z9DBHS63h85sIRWbthynGGlePRRTmlo9ClaoDpuQEQa
	sW9r5tzTjF5WVpuU/htK+CL3AVkUXUUAFsPsSMMTqboN5gJgoLOkvfKsTDgjFXxZ1SEa/97cYS1
	KNstlapPq62zu+nkydS6mTve4csAYiERGDxcUhHYNZVGUlwrwsmR69a0EEf1j+31Esaqixh94t7
	z4MCyxKGgt5zrqb4zs+82usRWhbqvoFPdVXNchztmIJgWMorAG6G5hEagtzKX8pC+BiZqlFQ+Rp
	Cm50Wjm1coIYuFU8N9WSwtzFnGlagUURxJXEdk8Fj15K1GeoSVsyVl0oWyBX2JDCVx3qRZWIgpb
	307/Vt2Pyo6lR/KOTSByIW1cGGV5V7D2W4enjpnS1xoB3ByRr8lESrPjfyZz/RCH3dNmaAHFA1P
	JK/bowhDHrKSG+K4JIsOlupSrIFsZDcxF9g/r8V+A9vq8sgwN2Iy4uCV6/KRm/P8IAIvlTWZjxE
	g0jvxAMQCS44EuH9dr1vVOfzaffixYm45BbHJjFhpTj/Ym+DD7yyt3/bHyXZpy65lzIVb6Rg3Zb
	gsDdKOahP/J+bBSzEXv7Q2T/jrVAsZ8m/+96ZujXTzJ/tQqFm/IgoQIzsw9Dn5AmTT9xVkTeR+7
	1dESvfwRL2meNUxAM
X-Received: by 2002:a05:6820:4d04:b0:769:1328:bcb0 with SMTP id 006d021491bc7-7691328c710mr1849858eaf.9.1798895312294;
        Sat, 02 Jan 2027 05:08:32 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-75b53e7e1ccsm9429765eaf.14.2027.01.02.05.08.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:08:30 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] selinux: don't check setfcap when creating a user namespace
Date: Sat,  2 Jan 2027 07:08:28 -0600
Message-ID: <20270102130828.11726-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <azhkhN1K9lxKNysL@hallyn.com>
References: <azhkhN1K9lxKNysL@hallyn.com>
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

On Fri, Jan 01, 2027 at 08:44:20PM -0600, Serge E. Hallyn wrote:
> Did you say 4.9?  As in v4.9, Oct 6 2016?  Is that actually the latest
> kernel under which bwrap needs to map uid 0?

Yes, v4.8 was the last one that needed it.

> But this will only be a problem for bwrap being executed in a domain which
> denies cap_setfcap, like xdm_t.  (right?)

Yes. In Fedora 45, that's 7 of the 114 domains that can create user
namespaces.

> And if you map host uid 0 into a new user namespace, where you get
> cap_setfcap, then you regain that capability.

Not if an LSM denies it, because cap_convert_nscap() asks the LSM again. With
the revert, tasks that SELinux, AppArmor or Landlock deny CAP_SETFCAP can map
uid 0, but still can't write file capabilities there. Tasks that don't have
CAP_SETFCAP at all still can't map it.

Thanks,
Danish
