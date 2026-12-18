Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619996;
	b=gfQ2SkYxBPlJwjfhoW6c4/7e2jxeAbI1KEPyKgjejbrbiabrBrqcPw2I235AA4SfDT2p
	 q5Etfba0QOi7Hr1VBbI3dQaTjDgXRrokmzwRoS7woudNx0MVbcWitt0N5F9uqnXBrmBxd
	 4aNIW+aYXI1m55FPDUOmgmzBvM/pVLIa4ntdIMUI6ESBcwjO2YpzIl1V5jMwj4gWK3TCA
	 yGs6dhfOxq/V1mqZ4QXpyE2U/We41NMFNEAKXQlc6xomJ3V/yveO4jAevNYzXOAJZ4Nj9
	 vcQsC/vJ0Fl9hhQH+bjFYE9trqlqziXKJ55OWoV2Po9znstJG6EteIIoXH+/7wUSqvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619996;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding;
	bh=3vgSxADFQRDPPHS657vKORDweHg5VHRRoQcm8hmQam4=;
	b=0luMZVzZ4sUIn9aCyFSylKse4f/D3cnxCYMmvZlh2DwtBJzbLE68IlB9esm+/FmnEmIx
	 wCUz+vq3WLji1zKEsR+tQMsoxi7BBC1di9CXv+mvnbc2K2lxLlAu/6ayBRSmc7hzVr92s
	 xFwTZHF2jQmUOPctQK2NPplZknYAGxf2bsaZLRRbdJntg1bbYZu+MP+wKljUdAnN0C42/
	 KOGTFnkU3hF+JVnWjzG0fexYYuw42aJyShL8frPAyrC4doyPBn8Wv0YXPcowKa5F23jaI
	 BEJbsOLbn9fqy7QpVQ1igMWuFOOFyRcg/VfrzMQh1UV8vk4ugsiiLTCKd6Xlovqv6gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IcX42fFV;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="TUbHmPM/";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C86B6606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C86B6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IcX42fFV;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TUbHmPM/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797619994;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=3vgSxADFQRDPPHS657vKORDweHg5VHRRoQcm8hmQam4=;
	b=IcX42fFVQmyRlu/ivUIkn+mgoZ3oip0BSIjcHrbWvApz6jUr/Kw5NBx0GzJ4PY8kCEuICd
	EXPEKU3yPE50b11rWfVH7kcjjSdS+Skox+GT0zlKMuWdeJhbWSfZ41QtBbJ38zhInF3SJz
	KoYwRI//WjIh0rkIMZzYvtlXifN5Ws0=
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-447-E1ixS461MxGM2UjEXidBqw-1; Fri, 18 Dec 2026 18:53:12 +0000
X-MC-Unique: E1ixS461MxGM2UjEXidBqw-1
X-Mimecast-MFC-AGG-ID: E1ixS461MxGM2UjEXidBqw_1797619992
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-544019b1831so39981561cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797619992; x=1798224792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3vgSxADFQRDPPHS657vKORDweHg5VHRRoQcm8hmQam4=;
        b=TUbHmPM/DvnLFMFwRX+rrOOOYkwPDzjTw1HQfYhOJzZ9pa92oCZmOoq7zNXYfTrNsO
         WC0uOSLLeQ5N5U3srcq9Ex+rT4Wb82hMPZxZLUxk1ekOW/akIQnbfG8m32dushkudsve
         35ptGe8uCynFDrK5U18Zxt7qMnEjUp7rMgrRGBd8srdzCOCX6otLnou0tm3Cpx/3Q90l
         hRBaiuqq2M4wfXuLuTfHk8BF6GVTJKr81YljPwZ1FhK3koq04umrgnVfGZyKaPFg99pW
         I39V5pik5rYcj4UHFAlYW441sy3ziFtr/mQu0HOvJ/J5X2FtyJGaL0phfMyx9+uDljGo
         dTBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619992; x=1798224792;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3vgSxADFQRDPPHS657vKORDweHg5VHRRoQcm8hmQam4=;
        b=MCzgjBhF3GT9xsFgeXdPAc2gFn9VnaqMXe7QH9TH+pNCRVQdiN6673kxpSMh/MZ77x
         xbvMzjiDI6/LqZTyoLI5KLdgC1YgP0PnrmLVPOHRG2HpOUhjjku8FrEiCI2odazCT8O3
         G9EXuHaR105yrMR2QKpTfTE0nFSWDLR8qZ56ys3fmyMC/HQaNL8rpFzoMfFG/yYPzt+K
         RAmRFmZsTMKVYSXIK8jRH8OlzerHuHUX+EZZhJftXsDNiGvzmRLzsNylLqT6lR8v1530
         M8JXc3m9BeZm3n8Njh0SbW2R/Q4YEWxpsm59zQ8EAafp3yEH6Gu0+LGvRDQ04/vyVlBb
         IaOA==
X-Gm-Message-State: AB4q+uEE8ndKq/3+8/UOxLStI7mwUUR5rsbR/zGDAzLpYtP+65AC09L/
	aEiOQhV9BDKokjUxUNMaSdnwRg4akkpr7C3X6IiqizfX6nl/5JuENhJwDnigUE2mMERRyT0Y2CO
	8O5k4Gma2xgcQKUMhcSArjGIBbs6iljiD7Sk4PKfEb7vSuhxXxJuaiL9mzidE1Hu1dg==
X-Gm-Gg: AZFdTZf7azEpFwrpynuBwF/QpRgDi6nmk0/n/ebtvvUTRfBMdp6UQS97JKd/Ddh3MCr
	/oK/TeKU4wZXv1yBxIRcZaM/CQwuCkIVZRBHdb7EYX+9t9SRvQnC0Fcm4YXSL7miygJ4Cvpnc3x
	JQdMxrqPh2rxN+tK9CQUZIDNAs6YDmwXqJO+fVGakEztUol631Ej06blKbZxX1ScM9VoHXHJf/8
	KPtuY/XjL3c9/PuMDdeVbo/HZMZ3vMhHHb6jmGaiJtckNm17he5ZLUBLYBOC3LXGTtzfvdJuQT5
	ZSbnZpd8KagjzbK4Bq8Nr6+bhuxgghtLpogEnDgoCFcs9NpzJSot3o/QvxwNbyxAV6pkkS49ZW2
	tMtrBIGEQQ2Zx+sHarVzwsfdMjOqjrHFPs0SgakoM5ExK/BSoTw5kwkF9KcbzsVIngWxITiikuS
	7Wbxu1Fg==
X-Received: by 2002:ac8:59c4:0:b0:560:5d0c:72be with SMTP id d75a77b69052e-5605d0c762dmr45957271cf.75.1797619992074;
        Fri, 18 Dec 2026 10:53:12 -0800 (PST)
X-Received: by 2002:ac8:59c4:0:b0:560:5d0c:72be with SMTP id d75a77b69052e-5605d0c762dmr45956961cf.75.1797619991477;
        Fri, 18 Dec 2026 10:53:11 -0800 (PST)
Received: from localhost ([2600:1701:430:16b0:894e:ad05:215d:9827])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09d06bsm77037561cf.15.2026.12.18.10.53.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:53:11 -0800 (PST)
Date: Fri, 18 Dec 2026 12:53:09 -0600
From: David Teigland <teigland@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, gfs2@lists.linux.dev
Subject: [GIT PULL] dlm updates for 7.5
Message-ID: <ayWBFV73KXK320wc@redhat.com>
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

Hi Linus,

Please pull dlm updates from tag:

git://git.kernel.org/pub/scm/linux/kernel/git/teigland/linux-dlm.git dlm-7.5

This set contains four bug fixes. All but the first are very
unlikely to occur in practice.
- memory leak in configfs code (small but regularly occurring)
- panic from combination of cancel, lookup and recovery
- null pointer deref from racing userspace unlock request
- memory corruption from malformed messages sent by a remote node

Thanks,
Dave


Alexander Aring (1):
      dlm: fix memory leak on active leaving member

Ameer Hamza (1):
      dlm: don't set RSB_MASTER_UNCERTAIN on rsb with no master

Jérémy Jean (1):
      dlm: reject wrapped messages with oversized inner lengths

Yogesh Gaur (1):
      dlm: don't publish a lkb in ls_lkbxa before it has an rsb


 fs/dlm/config.c   |  9 +++++
 fs/dlm/lock.c     | 98 ++++++++++++++++++++++++++++++++++++++-----------------
 fs/dlm/midcomms.c |  8 +++++
 3 files changed, 85 insertions(+), 30 deletions(-)
