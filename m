Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109291;
	b=SjprJNZ/ldA+ZS7FEVkRVC8vebnqnVYPN7/grOXjqBW7M7U6PbaPIYP+y93iGHs6m7cs
	 fBnnjB5Nx+n69QuqwOYXF4ufOQhlB1WZPYso5cucal3SFh4URAqDVla/g24dt8eADhyVf
	 Am6phEHjd+DWQLSd6vgunKdvVWUuoLKxxKPLiS2s561qKpBQP3EwxmnzKij3dtOJmmp2d
	 TH/+QybRYK4HK48CCjOvOKVSiFzB0/UvvKomNLDTFxbH2hE471EmyAe3b7ncx3VwIC/DI
	 jhH5jErZR0WxmNpYVrRYwxvkdYeD2pcsdFlKhIuYbl+vSIzQO+jQs5haWn0F5yoiBhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3r7g7w8Sppyal3VKwdW/gDHMdbA7ZPC+yIMulFe+7Y8=;
	b=P8CHB9WcqCK3fQOMd4xnZOEfBRCaIzrcVOLDr2iFYwCmsP3pMbAbrErKin79sbkIRhdY
	 3TdCjhGd5+ygwPax37qfhay+kd3kAKDEuk6v76VdvckxykkmjM8CKknXhwVBeYrkpfNuJ
	 sW/yMjsBySoX5/r9/jQWFfsfjkRF4HeLOnIQdiDajw1bJoABn0SOZkf+N4BP65F8sXcw4
	 tZXiF7+7km/lXlz52GfzG9bctNXGtEIgR61rvTb42HUD2QT64ZqYwG1ET+gPcGlO65iOL
	 t/nXUrSqEoYlPYeFH66/edJWMF8pIMgKmPLsX2v7ViQpMIc5W7n/NABeZ79qbwf2vhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvPEhV7C;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB01A606A69A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB01A606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvPEhV7C
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b87040a20bso1555165a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:14:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109289; x=1796714089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3r7g7w8Sppyal3VKwdW/gDHMdbA7ZPC+yIMulFe+7Y8=;
        b=JvPEhV7C4yZUqUzlVf22nRrKpoHF2+QQth5DQJ3bapk4KPGu4uix28dzaozIxB4qNK
         9GXCOf24rSA9PHt4wYs2dWFUmBabKMgcb9Ep7Ivjj6Vj/KPUgbGx0v569vdoDxwugXdd
         Xsp1wxgptuUdLaFC6hxck6wu77AR/7Z9DaOZ1BkEiFeGzCMrdlYWMvbKye93bVYd+/i3
         qM1dUgvId+tceFS7oF+uNTDDCKupWqGHnPQk7vAceNrUkwdBJC8DQlAi8BDhEIprC0DZ
         utyzMY1Yl1JYwcsvuCiT15pHxDz5Cq8IMBruO5IbpUFNf9TWWal61M1+9HSpeXqydahk
         iwzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109289; x=1796714089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3r7g7w8Sppyal3VKwdW/gDHMdbA7ZPC+yIMulFe+7Y8=;
        b=MxF2ubatfnOFyxwijQUak4D+YK5e3pQyvK0E35HbhUP2A5bM2AG8LE1m+E6o1aB1Q7
         Rgz1nmkeeBB5OJkh5d9T2VRZoFFUUX03Og6CVso+Ex6bd9qJ9RGHppGzHu4r8uOVSpwH
         y7A8w5kVWNm0btl1uKJIjbf5wQWyFj0jcLPessVreCAQSvKBx0Ps7Z6gXwocivGQYulf
         S8RTfvuPVhB69BWjIDiCJg7FoNTEKLrfZEpkZfJ1XzEieWRBs+XrMSacXUxE6q0MlE/0
         nuaH79tACbfqg2PGCqFXU19sfv4zsY/AZZf2ad4J1opdjTzaUies1Yu31ywXM5e1T2MN
         l8MQ==
X-Forwarded-Encrypted: i=1; AL+hErEZuK0uags7dNv83pUPdwi5JaHxBidXr/5qzdl5qCwBwdEyiGwMgHFGRCBMDrz/OLsOcs8JqOVXFWXBlac=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+I/6t+qdXWV6arsY+6DkAktXGfx8NmjdVRFVTsVVWf0SAnFsg
	kBoyW6lCkRifWH8pfQnLt8XSFmCpO8APwH8NIrv8BwEP4lAVY5Rp1k/k
X-Gm-Gg: AZFdTZdW/HfUw1APGh2xdZy0BwCvbE9biZvXwZmPjoGr9t1fzMIozNRtlnkvDFZ4EWR
	1vAcq1QuUWUa8fr9Yuw3Oy4UD+1l7aLJ/3bvdLDW78iw+vKqmHl/GG4HrSJ2WTU2ct1fY/dYsu9
	2Iq5djVSWfp+8DxmFp9P/ZddWATUIgfD9RKquDdt2bYwbO9pXnw6usKQxlusjROrycBf/GKq6Go
	QqvyqvgCjQ9TIm4w7t+DlNLFz6N79X/PtqYfPxnkIw6bfRveGqojVdUBp2VeTISVtkumCsiOvBz
	VjdA8RPNEz7FOT7h2NIrUfGUoriDOC+SBLNCuwYhVGQxsBbVohT0hgGS5YDxzm0Q3gjkrXP2Pef
	AUcOYdYfONmY2KIFeYZs4BXt9rbZinTja3BZP6tLIrp0tFobyF/mXu7ZGiAbcf+LfbZCHAOrzwI
	7HbDAefrk/VElsO4WY3QZKaaCuhdVnRcv/N2ns4xmBGl7sRy0bNTPX+gADq0Dqh2bGz+va4m7gS
	zbpAXM24F4sDD3oel2BcV7aAFXXe/QZXYBQjvprAuJaw02WHGz9MOUFKBVYldyUsxD2wNxAFX8j
	YDaqiFZfGseiFeDgiooVx4y7UbIUGZqzF2FTp+r9/IMddvprW+7EBqaCk+O/E1XWvJYH+5w=
X-Received: by 2002:a05:6402:1501:b0:6b7:c8fb:53cc with SMTP id 4fb4d7f45d1cf-6ba37c90e31mr24108232a12.1.1796109288721;
        Mon, 30 Nov 2026 23:14:48 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.39.242])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm15338010a12.4.2026.11.30.23.14.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:14:48 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: willemb@google.com,
	tianyi@cloudflare.com
Cc: hangbin.liu@linux.dev,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	skhan@linuxfoundation.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	emmaonana18@gmail.com
Subject: Re: [PATCH net-next v7 0/2] selftests: net: veth: propagate check failures to exit status
Date: Tue,  1 Dec 2026 08:14:39 +0100
Message-ID: <20261201071439.7704-1-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <willemb.18c9c8b6e72e4@google.com>
References: <willemb.18c9c8b6e72e4@google.com>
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

On Sun, 29 Nov 2026 09:42:56 -0500 Willem de Bruijn wrote:
> This no longer applies cleanly to current net-next due to recent
> changes in tools/testing/selftests/net/veth.sh; please rebase and
> resend while retaining the existing Reviewed-by and Tested-by tags.

Done in v8.

Thanks,
Omokefe
