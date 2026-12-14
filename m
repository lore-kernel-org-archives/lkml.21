Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214089;
	b=wgujWUhe6cuMXRS6Q2YzxHguB8vJAu/kOXQHysAldZ1HL+C/IrpNTQGy3ERt9I959Q04
	 zsf8vRF/NY6+rCns7kO5wZ2JSBPkA7NZmFAnw4RiUvo5KNhl9gd3hioINnB6ZLQ6h4BE1
	 sQ3CY6tEWJ4nMQHPq9pkluIPviT8csG1XU2rgEwpfto7cOJLHDRKcniRlAddDh0FZGv0A
	 OaYHozDHyOvn1R5Km7ORqMylWj4b7hCRpT651A7cNONUs3P5iaSBeWTzbj/7Du3g6du4d
	 jIBV6TXG/Lz21gimkDL8uDQcWu95eVb24wy3UyikRse8Qh6w2lwZ0Ealb0i4dtD0KCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/HRljFhSoAokdEWF2O/cOrfZZDiSgUORim0Tn7ashns=;
	b=hWrraEQmCaoOoDOSFV03Z7/d4LoxjP6xD2MLDKu2enAr5Ob+IrHd5KFR+aaO/OG1gK0S
	 +b/WJKcXEDfMm3pYCz1+AoZbmbY7UXC0Vjr5GgvI595Ir1pMsHfCNM1dCXkXehvjwD4V7
	 MqTG3CXT8xHr9c09HNtkZFSIPyyQqRncY5cBXa6dUevF3fvEr7htcQEGRYN2WUS++ZoBT
	 Lz9dmWt3rtkBnVO+IcJYiYFc3TnDF4k4S/lRgjE9mlCiq0CIXxi4nvIDssB58EolDBW3u
	 iTapgKToeW+hcXrbe29MitUc7gusjPrvSrr4aCXMoOYACWnGSz9QEvU6yUSQilUYE3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9ljyPQi;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C36606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9ljyPQi
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-862bb0a189aso1000785a34.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:08:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214087; x=1797818887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/HRljFhSoAokdEWF2O/cOrfZZDiSgUORim0Tn7ashns=;
        b=K9ljyPQisTiUZ/mkrrpXwUiOd0ZT784c63BY2aCE6ZPXLsTPVG1wI1xVFjFpmQ8tyh
         snNNMe0p3OZK8iWstR+EofgQXURi2men5QeM+6aa9r1zwvUPmdZmf0FAa/zhN/wGGsGV
         wQKRm5UHg5YJQ9hxiQAm49ZfmUbNNphUWACyvWRcycznHnVrkU+H27Liqw1Gh2Utq5jw
         gtgI2tCiWo2OVFH1AMnqpW8iiN9sD7lQShoRL/oNlq2HYoXovYG5YVFT9CTcqV0Y2YW4
         P+U4Xm3Gz8usMAHl4AdLS0zj+F57BRWui+UIsZU5uY8SawZP2XRXsYm5MQD8K57htqVg
         I0iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214087; x=1797818887;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/HRljFhSoAokdEWF2O/cOrfZZDiSgUORim0Tn7ashns=;
        b=WCAHO5Iii5hvtPRx7IklzWGRnExNlGmAnrL1A6eAVFv02RV5ED2PZ8FC9hYtg1RqJM
         +5SWcZ1N3+56hwaVaWHS1LptyFPmJ/uk79O/VmEYbvf4NwKjt1Jarozj45D58vwSqvc0
         vJVR4KTGzfp8OGxlc3r9PIsJdAuIdrIdlNWgn0EbujC00jpD7SpoZCxYnx71wRQvuDHn
         xrvOyOXwXs76fsTNvIJedZCM5xWD44MwREzqmqBdt/74SSvtaP/lVCMix6d3v3ZMJJXk
         ySQ6DBs8e180SxRw7gl4nBFS3LgOUEJv1N/cyff31qcD75QksAcDrE8AzUf2LsYAMFrw
         mfbw==
X-Forwarded-Encrypted: i=1; AL+hErEZDZxWzB33O7gWTrqw9ijl0mf7gAh0uUNrPp1V5ceUqXm2c60ESvDUUkDVK+Paca/ug/qhaV18BfYEL7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8K94hKmJZmKI1Mif/zYKz3mJN8gi8oRdnlTiufz5PXwpKLzKp
	FRp63bT05yIzjkHdnISk1+cybAXY/BnnTMatS8ESJHcExsnZk5Unz7Zj
X-Gm-Gg: AZFdTZe6XypQdzqmAUQrlGNeVNC6B3sijKhqJw+HLBt8CoPNkP+vAlaDP7XrdYBHs1b
	zMh/QuImxk1LwUGPxiuDfo1En2PCOmHAAjsOKI3BqT3771X3YDrKi87QrRm9HC+HgE26W895bKu
	hWTckA8ai40dkFL++gPXEgZkkCAP47GI8x5rJnzuiUUOPIeVY7XHD4v0+DzuJDZe8J/+Bws5S7Y
	uFC+CvEXQq+vkc0ll87PE3voWTpyCNYqv6S1RqASr4LpcTSi2GVwSffxNJhpLGoFyPchvwm+3u/
	z325Zt+oYmuX8yw6Wv4lFKyXuMVldDE250UlEXWjaU84DB8CaBtTYJ2g/vyNdzjoUunBcRIBsse
	Ky/Lz9yj5cgH14933cSvM9eHZsKqlJgawL1/qcV1B0TFCmuAACzwh3T6WjM/5FGJLXtXOC+P8YX
	eM4p2fVaahfJ9J682Ut5GCZWhDS9zr/CFOiJBh+tw66wx9hPa0zavKVFg85ysb2cyQVN7Ziy18X
	IK1I0t4kPypuS1BSPkDXf/MnpX6nTc3WG2HVi+HvefVMNzThw8mHWGGVp6H79nfiJbvTjwsT8fN
	MaXB53uoHZZWsmBxm/QLnnZoJrXy1mOn9I6JX3KqD7cAHd4X4l+SCwtwdjraAi0kElYfc4iCxev
	OvpcZ6ABMx+dnkFBzPmlo47QqxqUJWg==
X-Received: by 2002:a05:6830:640f:b0:7fa:ab72:9e04 with SMTP id 46e09a7af769-86475064fdcmr5095488a34.28.1797214087496;
        Sun, 13 Dec 2026 18:08:07 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fa4628asm4337177a34.0.2026.12.13.18.08.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:08:07 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Zhu Jun <zhujun2@cmss.chinamobile.com>
Cc: michal.simek@amd.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] mailbox: zynqmp: Put the parent node after reading buffer resources
Date: Sun, 13 Dec 2026 21:08:02 -0500
Message-ID: <20261214020802.2366461-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261112071640.154439-1-zhujun2@cmss.chinamobile.com>
References: <20261112071640.154439-1-zhujun2@cmss.chinamobile.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[1/1] mailbox: zynqmp: Put the parent node after reading buffer resources
      commit: b3d62a9fe147

Best regards,
Jassi
