Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122005;
	b=Lq7d9QgoHFC2toeRo4Rbo76v/5Jv82CtU6SLYmSTZkZCOwxG3+geDbbNdeRjGXdpbQme
	 OIrVUqjlXumNHEYgTyBFWRFbEgz7RclbpVak3R76HW1NMxmZYVlW3NRmJ5ZHu8wMN/1AT
	 lI1AdI2OPt+Uiwq8Ke0aB6+HpQrkM/5/rK5do0POHvq4Yx8yzT3A6e1O5Nm84HehRPHCN
	 WwdIwjfYUJrryKCudhiTeRK4TGTVfVH+iGRxpB84kyCYxq2ePmHNCcFVG4TyfY7ihdlJE
	 mjRe72JTG749Xv11flZ2ruVjX/kW3Y/b7uFL8RL9UA0Jgz3R5JztPH1GGvQrCxt+U+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZeI3q65fSOPXaLFhesp8Z1SwQtJGaNd0weHqCacC7x4=;
	b=mIMXTZskT5k0D7K2XxL3uJSLr5g1ml4vQeWoxQXelYOqb84CSrWtNX+C3M+Q5Ah3fgbd
	 RZeFS5P75FG8H3OK9MlUSa3rw4Y/KFGZ0uCw2l4ax+/VW1JbWpTpnBpYMRREWAIHXlmRw
	 SkViA2d5ikhZbVvky0WyzZZXhJMkP/2vWWvjWsCA5ChsE3oXnD0DVqjMQ+WWYlPP2D6y+
	 FPKWO7ISMSjpC1lAGweMxiqe3H11kFU1VJDRK7yx83M2rkGSKLHDeADC84RCqwPnfPCdh
	 a3PiWX3YeL/8hHNmaIp650Wnd6dyf+szTVxCpulN93P1fZZsKw4sSoQQvUbN9QVHbiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a/3zn1UB";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B07E606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B07E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a/3zn1UB
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a2af4c8d00so4100215c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:33:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797122004; x=1797726804; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZeI3q65fSOPXaLFhesp8Z1SwQtJGaNd0weHqCacC7x4=;
        b=a/3zn1UBHFqSdo4jud5vgxPot95J8GKjB9BUSfis1+3caW9iYJncwqXiMIdHYpgLd3
         FSYfxnUZab8on1MtJ0QUALQZ65fZYwG36Z6N/ad3EU6YHNbHgyNrM1/NV7XDPBPLHZfW
         d9rQASN2TqgoPuCMIZEAAfST5jtWRrxAXXZc3cpyMTs9kFudmBClgFzQYlN73QI3YZ0r
         SrGtpdbt/gq0GZKZPLe1u4+vcaEEm4JU4OOb9XtenFiAV8tDpWMNOG6hd0ZLLBSNkkom
         TRCGydCLBSkuxb112Kww+789i11N4gi6KZxGaY9szr7k0ZPlVy5BfSzsIlsIJD/uJiJD
         1o6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797122004; x=1797726804;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZeI3q65fSOPXaLFhesp8Z1SwQtJGaNd0weHqCacC7x4=;
        b=uB7Q5SJmFwSVvuTjgJ0WaZG5RoaXVLMlv5T1cFlEDKvAs8EUxq2KADxx0Mb1zwxttQ
         IoKPA/x5GZEQ2GPTXVQPeQ3bukiMxbc3mBttFsQ368InVMwiQLLKG47zRdIlq2wxrJCO
         Qf0bICG0KZZUPSf+EQFoDVw4OVv+LGeAmaVjH5zK0jkOdv5uyAe4l4v/RH31BgZ1ajG9
         CeXC4CR15a8Br2Qhdj4XrEcOkG9F+K4T/fIc/Cdh3wtBX9s1K9MMdmApcOMO/DCvmGSX
         xYc3No6iygEWQBtBsAmWpTdzj13t+Nx/bERz0SjHICloYLYUHvBsx0ulfhX56nYixTqe
         5ytA==
X-Forwarded-Encrypted: i=1; AL+hErF5CKlmYQj0UNSHPn5inHqgLAGuKGerMcvCPVtkbtLQzRUPXw/6n4DjENXjoV2Yj/HjE4Ip18uA5EhLb4E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QlvsSRWtrluegBzM+s9gTEA8eQR748d6TFDuepyqi0yCfz2v2
	6nHnAg4d0IYEx1Zs4pvQdN5JW5JpJzb5FMsBa8IgZwoFuL45fAKhK583
X-Gm-Gg: AZFdTZe0Mmb94E50YFIIzs25SJMI8TB2AMY2PinwW4ncnys07+N6i4cOg+DVA+7VNcK
	HvQj/hkAaKSHBAV+10QoFgiuoKUj/h5GANBL5uVB6VtvgyTlKDvzt1fyj6vau3SXxOPhoH7yEO+
	Hit+tISteE/8fNQGoBNLD2uu1YhmXnzwglPY4UnX/aqqUyrDqqMHWsxKi0xKcwtbkDOLXc5KoP2
	tIOJdA/GQIs4FO9QfeDT2oayvjz5JFJ4ntEyBpaZzOtu4BbiHbvk4+ndgq81Utl22BLKAjZhNv9
	zsBRorbr7NRsOsrPBHWhJsRZqLUgTB5BRuoSaPjEJmvFEXkHaTQlY1vTSdo3zuPdWJvi7jQFq0N
	oOPQB7g7OWKBnUROWb6DmM+3LSe1pt+nnvnRlmauWq26Ys4U19mZqfoGKk5xC1Xs48wHch8T071
	fr6JHxXo/soNzKP3XVVzweteFltmXUUmMefAycN7M1QFZB4WF4nEePtQqL/Hnw6s9p5HRCZ2HJ8
	qZVKSzh6Y8oErrqEPbcnN5mTmPLHBHYQRiUAEiJYlGNrlA2fwZ/DRCN9izwOzmykfp0bEOTEtbe
	XmT+SPBn/drtQaEp/7BhsTGfGSQrBrhIHzOuY4eFQPWAI87ki+VH8Rhi8Q9ORFWIJYx2OJMs25u
	az3txYVyiYibWx+BwlBt5tH89VeWVH1Mtwc4TtGbIoyvrvoscj9y+oxFcZmvKo4cWziScu20JU8
	2cZGdX57/hlDEc2i2JGq3J2ND9Z8Hr6A4ViaF6ZCV+TEhy9OMqBPoo5zECrNxU2iI=
X-Received: by 2002:a05:7023:a47:20b0:1b6:15cc:b81e with SMTP id a92af1059eb24-1b62532bd9fmr1393417c88.26.1797122004461;
        Sat, 12 Dec 2026 16:33:24 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.237])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622123a51sm11449084c88.3.2026.12.12.16.33.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:33:24 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: npcm: initialize the wait queue before requesting the IRQ
Date: Sun, 13 Dec 2026 06:03:12 +0530
Message-ID: <20261213003312.225414-2-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212034854.2883955-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212034854.2883955-1-yuanfuxie@stu.pku.edu.cn>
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

On Sat, Dec 12, 2026 at 11:48:53AM +0800, Yuanfu Xie wrote:
> +	init_waitqueue_head(&info->wq);
> +
>  	irq = platform_get_irq(pdev, 0);

The fix looks right, but please put this next to mutex_init(&info->lock)
at the top of probe, so the basic init stays together (Jonathan asked
the same on berlin2-adc). The commit message can also be much shorter.

Thanks,
Arnav
