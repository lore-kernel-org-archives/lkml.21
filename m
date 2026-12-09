Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816538;
	b=HZpB5aU6vR6/G+I/SmoI5geIaYCItz7cVrtQTqYVZRoJHfAcWRU4CfKJmDPPH+TElEoz
	 /DrXW4vQRusIwpKcp/JgVrCFyiTQZCF6PQqnINgZtLcVRmzpJ0Hdlo//mh1EQ4D9FvrQi
	 9gfzbiX7XeFrTXPlyg5tSd+H6CNvdEbsVvCWWHr6x9QT753PANUmihYoSGkkQhZWQ3Mu1
	 /gyrTpKtVobby4gtBPF02NwMT1B74mkH+PAje3s7F/+K3dcyMN0243BZDWLrGDYd0GokZ
	 5l8lLqLe9KF5xVHAcjtAb0a0qMT7V0mgjPHkBGu3lVCJohG5Ep4GseE9vqVcL1spuOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e0ZwKR8lYZY5c1bd0/jNUqe5ETBVpYzMuECH9HvMwx8=;
	b=bC2o9QIJNPcgw0+2fjN/3n99hgIV/l2mxndJh1vqJhDsksR2RcG570Ef8S058tDtCSAc
	 ceEvOaHw+z6tnwROkQDq7zbiZU3Dc1P024g48TveIeZeWeA+S4A3KLciikB/HC/QpRmQv
	 uWE/fCKSvlrgs3i2QPPC2nf9YZNYdU69/8E4irQmjfpKkjLslY7q94jlSAM7QRcHXCu0n
	 +UbfNeYzq+RB/1p/UH9GF2cDOpOtQy6b5Mlcs2nfh0VhdSN59Ew6tviLazjaaGn27HCk4
	 7XQipflyTQgBhd7KmGYPjwPQ162gZEa7nwENE9tS4s79pXTH8W0ZYQDQLxupfLLcT5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tn/lvLwR";
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D9E606A335
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D9E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tn/lvLwR
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so428195b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:42:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816537; x=1797421337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e0ZwKR8lYZY5c1bd0/jNUqe5ETBVpYzMuECH9HvMwx8=;
        b=tn/lvLwRk2zis3mkDsrCu1oxHq5CXSPBwPy9bcUQpAUC7rrfmKn7zp81ogs/K9nO8k
         UdatQcLuZVfrO4QM8mdmzaRTn6Tjz5cdWjteuoG+T8t1HUumQGgt5knkJ0jwCp7Rg6Bu
         wmnxZXt7AJgoPX721KahC210OczCE5vWUZJ5pT6LExAnLeRmXKH6ZZGF2t5qgE/dFZUA
         QT6UwMOipuz7EZUAIoUqDxWXpjEgSwF0pfLucXdP0U30wKcKEwTafnyahpultWjDZaWV
         Je+W30gVpSf9BPNMqlB54/SlpgV37904s1y8Mtf5DXsiqda51k77TvS7arDAax+n4YIg
         65jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816537; x=1797421337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e0ZwKR8lYZY5c1bd0/jNUqe5ETBVpYzMuECH9HvMwx8=;
        b=NqgvJPqm0qzRVNextIrePdeiRMDd2JkZVHyQ+DJQUr+mBsc9TofnmEsMnhWHGXbOlk
         hcNORMJH9K+XF68kNzEPOGkRKvW+buA1ZsmYh+je/LOiv4E8lUqKKAqRKIvwGSPP+N2c
         W1LDGTm8ENe+hFD4/tY8WSN1vSzK7/R6Lwqz18De4gei+58XDdPMzo1W6LSguJFsPIcs
         okOtVh8nRal0JpbTdWKnjl41BUJt1/256gh9dm32n36wzBPPyXtgmcwjxg/Xwx1zraPq
         A7OgG3b1A14I4htakbBVYc/E+5FajHHMplBmKkZOY9iSbR24HmIURQgklFGyVHsQNCLk
         ECWA==
X-Forwarded-Encrypted: i=1; AL+hErGv5XJvx6hyMr/QaOkmC7UmNuKp3l+VxCLEHcsixBqdzjFvz3NL41FfI5zQ8tGMYDAvd6AH25yhojyG1PM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuqM/M3CiOeU1A3Eupuil1PGvCpdt4g/R7RWk7EApD7ZNfSYGG
	Z0XsK2GyOQj1ErVoanhFY69GpdFHEvM8SXbLNoYlfTEcQh/zsOdVsqUO
X-Gm-Gg: AZFdTZe2YHo5LghuPV5YXGGo+GHreHOBPlqpCEjg+KSGaekU0yNEKBrkUqMo+awtn9P
	yLR8yPYUCvE0L+27kyG1j1HJXdxxNmZuxKotW8otLu6uWO3Iqoaa6EHfELSuKazOixJT1G5mEwR
	g57i+iEQZjkQ6R9bZIoMkxdffrAWk0Q5lY4yniWqm0zIckMDtN3OMhxEHLCuocuJEZGirfDvndS
	E8iN34Z9+iaAumz7YWaN5GatGFqJRhMNYeTjhUzo9qkEjWvg0x+EfW5ZgQWYd6rHCIARM9uiD/9
	hoffyuFvFL7LVhG52tKDt6d3Y2H9nBC684/5V0ru43oxGB3lcHKeLvjxtJ/+HSYQ50PlpXnfHrf
	yJ3Jm5C/GLvhYcjnZVDY5CV9ILt9zhmjbUZt5xZLuiafJxmjAetIPd/UgU1LmQAke5kxO8H7A6f
	wLjo5D1lLxPfeIfT/x9805sPSvbK+vmOCvOTAoLVr8lJ6bBqYJQs0C7WEHW4jC1o4sdt2622TL4
	2hxIts8u9coXwvZR95BHT+vMvEYXSMzicEildKfuqVvoMbalU/EoUvyk1nYXDKxJGLSLslbQE9g
	wNJBq7e0sdIyQ/gPs916s092XVBCaj+FXg==
X-Received: by 2002:a17:90b:3809:b0:3ac:a11a:7c7f with SMTP id 98e67ed59e1d1-3b86f6b969amr2483726a91.23.1796816536981;
        Wed, 09 Dec 2026 03:42:16 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846513e0sm1854484a91.13.2026.12.09.03.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:42:16 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: Ben Horgan <ben.horgan@arm.com>
Cc: Ping Li <leeonion.muyu@gmail.com>,
	James Morse <james.morse@arm.com>,
	Reinette Chatre <reinette.chatre@intel.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] arm_mpam: make the mon_sel_lock guard return -EIO
Date: Wed,  9 Dec 2026 19:42:11 +0800
Message-Id: <20261209114211.2449142-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <977141e0-02cb-4be6-a413-aff13e9995cd@arm.com>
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

Hi Ben, Hi Reinette,

Thanks for sorting this out. Reinette, thanks for the detailed look -
and good point on IS_ERR_OR_NULL().

I'm happy to prepare a v2: switch the guard's cleanup condition to
!IS_ERR_OR_NULL(), drop the Fixes tag, and update the commit message
back to the internal-consistency description (without the resctrl
justification). Would you like a v2 from me, or would you rather pick
it up again from your side with these changes? Either works for me.

Thanks,
Ping
