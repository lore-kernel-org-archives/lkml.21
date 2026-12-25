Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182430;
	b=fdqnCcyH+IBneHmLRiAyOWmrhSoniGxmyI1mkBZN9ti91GkZvlTF43ZyB+msU1++4Hmg
	 60Fp4B7M2mjpylev1EHhpPZu9smvJj8lBpl3qcslhuwnKgx/X/kGfYTKKzkPiO509GDc+
	 jjxn5atc5QYEZWgru6tz/kJKVBO8r8lRDj+wlFzyOteTj1I2DX5TJdDpS6RcjXIIz/JaQ
	 H3bn3b05BcgN20dhtn3pNLum8QdgiEQeATMv7tW56H6uedhGTPwYxQlVmjq//1huwY49P
	 T0vq/IYTR5XgNMSgIPgSNwYYTnWbI8jUkvATXNlEnRYyJS8NdfijJjyTK7eqNp1laoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lvj6wPqz7Z+nckFQOx7wKter19V0M+fDDqmYzJgpKKI=;
	b=22FVS6OoQnALZJcDtlG0jlGH5KggPotmsdSavBHeGxeL5cTF40OkXnusUDIItjZMu6qE
	 6a27DeCOTmon7DDabIIPRC/XN5QbZ5uNJSi2oMAe6Zk4LU5V5cYfr/iGPNO3Pygh0YR8I
	 wq7qZOny056lStyLDE+fANSqRQqss6Td4GP3a6KubcSc5+xrWB8OSp9XkfKBliWer+opL
	 xOjn5pzuAbob+zAxVv9urA2+xtIslbG2RGFOdkVdn+wD0OhLss+gPGTc28HEpI7KHCcXT
	 7P8GLfnYSojkp64qghoFdtroX/gTaOi0kYsh/NIXvz2CrDP+qnCCosTCSka4pxWZBqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEvVnlhA;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4A4606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF4A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEvVnlhA
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386bd881d39so4242445eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798182429; x=1798787229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lvj6wPqz7Z+nckFQOx7wKter19V0M+fDDqmYzJgpKKI=;
        b=UEvVnlhAtS4ngggWqF/U3fP0NSZptgwOoun6q4B+8+uyVGXb5soKIj2qiEHbpnb6u6
         iNQTdXl5jGyHF3Qc5P0Yt9NxJrgA026yrqRXDI22Fzr/ugE0SoFkxiK6Xl+xpq3dZWEB
         0EHgJI+ZkXXr3GMgSDAgyc/OXxWJT+9FXfbjEmMdS5ao9IKwZnM6sDAWjbeo7gRRv+DS
         MBxfSRfjm+gcvRbAOn6YllqLC8frCQ8snZdocWLzgsx289in+n3VGNtrYmDDEPsebsax
         wz+6Fv5mmi7o5bU2CxPI19aIzQIlZ8Oa81+Xls7ja2rf9ujJOjtIhIBrEvgwn3neibIL
         FLwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182429; x=1798787229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lvj6wPqz7Z+nckFQOx7wKter19V0M+fDDqmYzJgpKKI=;
        b=mCbeLbg0MEqw0RGJGA8rUj0vZmSOtIIudpOd3aQEzGEbMwYD+cX3A4MOD+AC4OoOmP
         Ib67RTJL++/wd0XNIXAgngrfJTQegQdp8/6fLU2JOIaiiz6OH/5qFNVGfpd2isF6BAf1
         qM1wPgs6Ancqint5pjzsA98+h8JRtlZW4deu2YaT715doRVn0opLOn8V1wwxYzyyW5Xf
         3uPq8U49ltdT/iYYlOvb63g7G6o3/uwrGrjVdlNgGE1JHJnt+uLcvvWnWZb4d9cLRa8t
         ghbRFEY2HsCL9Hb4sGz6M0QzA6iPVbWiy5XrfZd17jLWrqG2JTcymJmStXE7jV3Va54Z
         WTkg==
X-Forwarded-Encrypted: i=1; AL+hErGDFriWWpxKGCk1TC2mDWqgtS4Shzf1ErPXXK10eU3oBoiDd4YQPJbR6dkuHMyL9hz6rkxWwqQwb7IIBPU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz/85qP93AaQJOCLZYGarQjpixywtvrQCzWMNefJQlqiyPRzsk
	hn7rNFz/8I2WbtvK3MnUbvTGLcFkxF6h44//fHfUGWy63yTuSJRck4sS
X-Gm-Gg: AZFdTZdZP052cTkA4yyeZAPRNbJiL/+5SVTziCsVD7Gb+mj4buydfDxRf+mSNnZ1h+h
	BY8q3EmVptGNefgS4CBQboGWHqI/jNexaf+vYZOKX31upAfS+eoFNk50IGg3YWEWSXptnnG36Nt
	0WA+4V0vxi4ql7AsBc1LWAgGgNnQ9QlYzvgHFa5Mh1QMfFQmyki5pbNBz9coMcvi4HciPeygcw2
	4tRxJDofYMX9hU/rQqbruJoS8XApv3c4YbF9C/H9Yj9sVIbCapu2xTnWg3H/GprjE66m+M7/ieq
	UlsHyaNgfL1O1Sk+Mmw8yw7KS+mJFZINnoD0IPhpi9uhIgIcUV1v+pbGWM/uyfADcwe3/rn9Dwh
	bdoJ1gLpbqimKXOQPGt4M+DQq/PbVW16UUguusUxiTbO5iXIbYAsoBnarw3uYhPyIsDtktSKq7B
	dfY1z7zcqQ2J712y8HdUriHjJoYnJiON4GDG8pnTW8RpRCbk9BewHUik+jXbvJiTm8k6KnmV5YH
	HHXNm06A8m8b+hGU5C8fZ2WddORQbOf8ISSrteDsJQMUAMCUuY81+aJI+I0bbUSpOwT1RyhKxp1
	MTRrIGO74Aawu6AKE01dPhnagmTzPYKcQZOYzRbyMSq8fc9CatIuuFZI9j3xOdNDeg==
X-Received: by 2002:a05:7300:8c2c:b0:38a:44df:5d21 with SMTP id 5a478bee46e88-38b27905219mr15199449eec.25.1798182428938;
        Thu, 24 Dec 2026 23:07:08 -0800 (PST)
Received: from localhost.localdomain ([156.239.40.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm59770518eec.19.2026.12.24.23.07.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 23:07:08 -0800 (PST)
From: Dailin Guo <dailin.guo.dev@gmail.com>
To: Daejun Park <daejun7.park@samsung.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Andreas Grapentin <gra@linux.ibm.com>,
	Marc Zyngier <maz@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Shuah Khan <shuah@kernel.org>,
	Nina Schoetterl-Glausch <nsg@linux.ibm.com>,
	Douglas Freimuth <freimuth@linux.ibm.com>,
	Marcelo Tosatti <mtosatti@redhat.com>,
	Avi Kivity <avi@redhat.com>,
	Dominik Dingel <dingel@linux.vnet.ibm.com>,
	kvm@vger.kernel.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Vivek Goyal <vgoyal@redhat.com>,
	pdaejun@gmail.com
Subject: Re: [PATCH 3/3] KVM: selftests: Verify the access type of faults handled by async #PF
Date: Fri, 25 Dec 2026 15:06:56 +0800
Message-ID: <20261225070656.94723-1-dailin.guo.dev@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223-kvm-apf-read-faults-v1-3-6264215e2c1c@samsung.com>
References: <20261223-kvm-apf-read-faults-v1-3-6264215e2c1c@samsung.com>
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

Hi Daejun,

Verified x86/async_pf_access_test on Intel VMX in a nested L1 guest
(Intel Core i7-8550U host), based on kvm-x86/next (692aec42b449):

- Unpatched kernel with this test (kvm_intel.ept=1):
  fails as expected ("Guest read was a write fault in the host").
- With patch 1 applied:
  passes 10/10 runs with both kvm_intel.ept=1 and kvm_intel.ept=0.

Tested-by: Dailin Guo <dailin.guo.dev@gmail.com>
