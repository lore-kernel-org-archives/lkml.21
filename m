Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795954515;
	b=VcKRtX15J24A9LbjuE1cF4EDZNc/vTYtYYdUdseXQMapFtdjc91r6UcRkWT78EJnzYsf
	 qnKuT86neXdvrUby80+6IgUg7hwbtywqREUr+4wsfzdaFNR6UUatjtmjNR4A4SjYjVMN3
	 YUao1szsdGeHmTQkPfrpdnIp7MJKvClFEllFVqBx+9Se+q5A1sDcldQcgJK8LHhbRdgc6
	 +a2gZ2pGmxf7yZtIN9FfeycUx+w0QgGIgdT+w9wkZwTPcMUZX+/Jg3/Iz36APD9jLefNE
	 sqIk0OwWvY/qDq2VnEs70KKyVB4LC5D8wmbUOwYrIBrbB4XfARTA2U/TWR6pO4owdww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mnxJ4aeOBh91pWybIkp8IFTf+oG3ELdkXs3mqnLxDCY=;
	b=ryw3mQGZywQ+py0wkuNespKpmZFTYxag4pvuukFrdmVKQVFS+PVeojnbpsYeDJFyqFFW
	 5CN51+KI7q0jj5DpN+lnHV3Hpcf7JKJQChaY/f+7FcqkYwwucBT0PChab5BuTqaEnpi31
	 nhLD99oqUh7tZq1uwKwTPQgWivWnMoTq5K6HtSUTF0MOZ0VP5G3FvuKXAen6WZw6zVE7s
	 nq4kPEQtxNngCP8IJa+6Fu7/02nWUlNe8M08gBWd/ymigG5D/wGVTgpBHUO2rKtJhqAkv
	 pJEkB0bqOiesDVggJE4kBHnd/BrKAS1V0rjKLZDWEmnnXPEX0kMN2FNjx1hE2yHdfSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0by8/4Ci";
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C7D606A339
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 12:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C7D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0by8/4Ci
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-387006852f6so27694eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795954513; x=1796559313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mnxJ4aeOBh91pWybIkp8IFTf+oG3ELdkXs3mqnLxDCY=;
        b=0by8/4CiDvSa5oVzq1+vw/g6QkQcrKVNc1vFYJojHgk1+Mm+e1rzzMn8HKsklVbwVz
         +vYXbJsZk7YxULJfffmx9tYQJayX0jAJ4QGGaNgJojggpCIybFVNspQWhd62Ca5stjVN
         oCpcunUqnxAnD0MuMIlFyKiaFGNHHFnSZuGI4gIHyh0vSIAB2kSqa90LTRzPx24awLmw
         kYTQqXGYHPXDhqmAZzL0Sg5EAS5npkh0ma24DC6pgVdC75FEr4eFWM6yX7vrVC8u0yY6
         e/cBTwq+RH6T94gX0UWqD6JyL7nMjkjEDGxJ3ifqoBxugT+SKpBMmsF6fjpLLpZYkYF/
         5FDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795954513; x=1796559313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mnxJ4aeOBh91pWybIkp8IFTf+oG3ELdkXs3mqnLxDCY=;
        b=0+Wrj3GGjHPwd54xCFWDHVrerPPpqCF30mBWABX1mI/of+d3PcauFyyBWAVM54Z/oI
         9Rc7SPiwbzaXk2DJwD8tb9/3Qd7Vvr006rZmG3C29EIjiAyyGEQEetYnHwNhQLjwaoZO
         H3wb0AMIlx6hHD3LKZ7aSUxzt5AAy2aKa984EZ57NI3pdKnDuZCe6CwRSLZLQbn3ulMZ
         fr0Kh+l2TgKbSU6RieVVBDHteLscGiTpy9xvCWuRTOD/dRUxRr6rE0gMnJCisGg/Zg0p
         Pi9tbRx4Oweb6rFMqIdcorUyxVYY30B4qfuq+RRTTKH7uKLHqsaca3ORGsRMgpYrYP82
         MjSQ==
X-Forwarded-Encrypted: i=1; AL+hErEPDN6WgMTru16mKO9e/fzOVsx2A5kHJvVxhvzzQkT/M3I2VY3mz99NVLhYZC5XUuPZ6ESwU8BZNfj++2Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9K8vnitzSibQZKVzTtKnj0LuK7W601Enq31dYvMP9rIqI7veqW
	a4OZj4G+lsHjQzyiall5Vn5iFnJ+jwCoK0fD7pU6+nZDcHicS/bYuQWB
X-Gm-Gg: AZFdTZf1Hhc1QwryjD+ZpH/vZ5M4Mcgx0jbE+q/c6mIlTYUmdzsJzctcx/h1gqlIYhg
	YJCFEzyc2/YyK5JuTVyMBRZufGWp1jmUrGdBmPE1QInSukg38ar15R13YH0Taq8N2FMkl8jm8eB
	CKG5T/uALazTgcKyZP6qrHZwpmG1CmeyRoCZ9EOeA5lWnhjG132+fonza9ZfjVSDqzZ9mvyIwFd
	vp4b8sHrjdtd9QKzMgdlctS5expB1qz9Y5YFenPOC10M2RhogjaZvEiDx/VOpLbnzQLFMdrF/Gh
	c+0ro9sr9epg5QuDQi2W4QRXREpHPdOJjxVmLdqeILEz+yWpmfwgDG2+yD22SiSBgHLTE1ZryQW
	bA4k3jgJBcwAbl6uhSygDLAE3mdr82Xpv6JujcGuSMdZr5GHy088SvEaxISlWsyyM202r5QYEzx
	sTMSICJ6YgsugM96QSzjm2K3yXwqujD6CR6GryhVkhtVTcnluxCOzEOwAtA8gMOyC2W92EHu5H7
	hqrFNMrJer5YGbpDJqPQieyqAh5+igNbpGxKWMiIm6v32Sgjv91CRhFCuRkhS4WlBd9lAox532a
	SBcAiMuoTnOB7EiJmo4+JAqws2FR8gIBh4VuyUA=
X-Received: by 2002:a05:7301:fd07:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38570844f7cmr29297150eec.11.1795954512922;
        Sun, 29 Nov 2026 04:15:12 -0800 (PST)
Received: from WannaCry ([2405:201:a418:c1d0:90a2:f39d:9eab:aa4d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm89992448eec.23.2026.11.29.04.15.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:15:12 -0800 (PST)
From: Adhyansh Verma <adhyanshverma2010@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Carlos Llamas <cmllamas@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Arve=20Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rust_binder: return ENOMEM on shrinker allocation failure
Date: Sun, 29 Nov 2026 17:45:05 +0530
Message-ID: <20261129121505.25526-1-adhyanshverma2010@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128153529.144983-1-adhyanshverma2010@gmail.com>
References: <20261128153529.144983-1-adhyanshverma2010@gmail.com>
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

On Sun, Nov 29, 2026 at 11:16:32AM +0000, Alice Ryhl wrote:
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>

Thanks for the review, Alice! Much appreciated.

Best regards,
Adhyansh
