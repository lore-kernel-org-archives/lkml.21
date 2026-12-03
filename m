Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317854;
	b=y+JSAtORLsNt8JEQFOEFawR41DLPINicS9rAhWlMnKGXBOuzn9K5OQTRnl2cLZJ2ECB5
	 iXalKx+TGqYpLOEk6hhy7dnRa4tfWUn1rkDJ+eJfhRXknucvaRlnuGCGSFXKUtoExA3pS
	 B7FeUpNn4MKgQSpOalDecPYj47YQUWXwx2hqhlRciqr1YqebOx1ywfUHRXImCKd4pJuDZ
	 dezgv14pIMOA59TPXIiL7FzLjbwNm7pxoWkbFP5vey2NU5YKS6KVAr9KSfu9fKQtXBfMm
	 FSmaS8GkghjewuVNFfZ/0cJOp4nD2wgX1ZNSwe0FqRW1Jwf+V6RrJMXZ6YeOgQ6V8DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID;
	bh=4PXs3uvMnAngj2333umSvaHVa8u7Z3YLR/H+m6PRH/8=;
	b=jpTnIcjXgJvx7dLaEJizNFY0NK2HhUg9F63NN95fSWdVqQT5wDOy+ny4rWozYlXoouKQ
	 /bNLKfe6TIqcog2gP/8YCt4uy5nhDqfz6ln7PcC3Im1StQ5TylvLBoyM0GEO7T0Ft7uGY
	 FYDXtnOc83bfZo7sJvRcPzc40DMYbol0Ty/mUrn5gd8m3pidQlE/wzR70YUR/4dDrBNei
	 AjFtam5hZM0H+qrly5mpSDqsQ8vwlhao7uUx45QQNhbTB/VZdwYfnRgrSiDGJt4lUv/YZ
	 zs062/ntzJIiOa0rzOQOejHZe13A463LFCGiDz2sMNd2fhv1qjmEpn5zvOKOS7t1QPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sirl8zKA;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25749606A334
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25749606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sirl8zKA
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492690dd5daso72832f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:10:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317852; x=1796922652; darn=vger.kernel.org;
        h=message-id:references:in-reply-to:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4PXs3uvMnAngj2333umSvaHVa8u7Z3YLR/H+m6PRH/8=;
        b=Sirl8zKAQsIYD0mt2k9Piy5it8nlC6QtWfukuqrkDcSKarUWq55usEJxb7Mj7IdOqk
         MgA+gO14/aMMm8LtB/nybWyDJuA6rbbMB9/MqJ0Qsy/zd00yPx28f1Y5ICsvH/27oRm7
         YFEzeEAazAiu0H19JAWi1CDrnzP6T1Rt+GkOwKl5GD0//S8ULLuVfd/jo6qqgkMQrLWt
         rJrDI4RWAnvQQw75e6JpIYgob0dETY1HTIr091gt33V+AkVqKcPwBGz9afijW3eSZPK1
         k7kYG5WczspvPWfrV6hQ40mvEb+TR7OFYBflXTW5SnGcjfhQGgQO9Qxv8dOXN7qvWk/j
         Bx0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317852; x=1796922652;
        h=message-id:references:in-reply-to:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4PXs3uvMnAngj2333umSvaHVa8u7Z3YLR/H+m6PRH/8=;
        b=lv/2Rk3eBX29NogN0Wa7OltRwZVZ+Ul+5seOexdu2or+IfepFognp4PGyTGdCMKH0V
         wmBApOBlzNWJTHS4T97GP1pE3SBb+91IO/4VMbSLRwm4cN5tzt/4fF3Eu2S/1ttBy5Ua
         uq0ywzOE1QjwwpEHjbJNjoi87LM5qQIPAq7iVPXY7sZRCjFQo0sfTiz9Ww3Ic99DkrNp
         yUR9V6x8jL/uIZ60/thzdf93vWqYKuL2NOimfJFaPuHpU9eeG+vrLqS89GOeF/x1lX3s
         zyaUg/24yW9Vn3WwOQDRv71HEEckzAUNZZj8fAaBNXliBAtrVK2nphyo/RbGIdWctWIO
         eSfA==
X-Forwarded-Encrypted: i=1; AL+hErHElNQ7d+phariJiuQBTu7gWXhAbhkoWPHJf7K4uH3oPh5jKD1HbW6cS1/FjR4DOKiG7eSVeCOiyoqsack=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yHMmKWDjD2PJvFYIENojQpUzo5qVEX8M46r+dzITQ09BwwFCo
	R832IYZSaYMxtg3+H/cp6B7wwTcGwQx9uFcLz3CP5Y/0DD3/msXeewPS
X-Gm-Gg: AZFdTZe1YsRT6y3NPJDWSZ5A9/taOgdCu/CIPb1kQ7nPamO7XhYdv4+4xEatReZatxC
	KX6547jMuYmkSEm0ZxH4Xs9v/R+DQiC7xmh8YbP2EG/cMCyU3yGQ2VArJpR/XqWCSC6QutCK6Su
	WCf8BhLSkW9CMWWBnXzs3BT/L2B9ADRT6umsTxP6TlSJjadyzNs86Ae2dLLMc9kmIUsy76sktP9
	5IGb7D4HBIkDXLSjInVNcw2N/FdcM3SMc+W4QJlWagHfnsCQjSaMcc64WgHeDJ6/0PC7z+tHHYO
	wSzWYdfo8cKve2uvKOAXl5iYC+HBfHlQ7mkrjSbwS+UeUIgNtAKEA3Vdbuh5ydnvUxN2z+klDmv
	lXY4euYXbB5yi/SvWYGEuOV1y+4pav0hPrOudg/JrHoi6jmf100N+VN3e+qBMNXk5wnTPafVRq6
	K6Yci9sDFZFQ/PTsk2Mcqx+klXZ6UZp7Vt53cMpUtnHTr3LGKe9OHCygGeXePZwzgwGUQi5hS72
	+TVwtbAK3+902rcjJvAUcQooJGYe6kZ0SDXTryepbmKZALU/1apA9ZD5Yjw9SG6liCZ8wiRayth
	qvY9gXUgSzDPcQo0RopVptu1xEdYSnQ=
X-Received: by 2002:a05:6000:1889:b0:48d:ee35:b3fe with SMTP id ffacd0b85a97d-4abab5ea3b3mr104196406f8f.8.1796317852525;
        Thu, 03 Dec 2026 09:10:52 -0800 (PST)
Received: from [127.0.1.1] ([165.50.86.148])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm226803f8f.55.2026.12.03.09.10.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:10:51 -0800 (PST)
Date: Thu, 03 Dec 2026 09:10:51 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: Daniel Carter <yass27106@gmail.com>
To: krzk@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 yass27106@gmail.com
Subject: Re: [PATCH v5 2/3] arm64: dts: qcom: add device tree for Asus
 Vivobook 16 X1607QA
In-Reply-To: <2920a713778046808ee4a8c2b12002f2@gmail.com>
References: <45f11591823b4395aa19dd3a3ee6dc90@gmail.com>
 <954a5e65e7424694ba29836fba08c802@gmail.com>
 <6fc5be59b56e42728e33595d5415441f@gmail.com>
 <2920a713778046808ee4a8c2b12002f2@gmail.com>
Message-ID: <1c52fb1d3f6b43babd0432e44fbc18d3@gmail.com>

SGkgS3J6eXN6dG9mLCBoaSBhbGwsCgpBIHNob3J0IHVwZGF0ZSByYXRoZXIgdGhhbiBhIGJhcmUg
cGluZywgYmVjYXVzZSBpdCBhbnN3ZXJzIHRoZSBwYW5lbApxdWVzdGlvbiBJIGxlZnQgb3BlbiBp
biBteSBwcmV2aW91cyBtZXNzYWdlLgoKVGhlIHBhbmVsIHVzZWQgaW4gdGhpcyBjaGFzc2lzIGlz
IG5vdyBpZGVudGlmaWVkOiBhbm90aGVyIFgxNjA3UUEgb3duZXIKcmVwb3J0ZWQgQk9FIHByb2R1
Y3QgY29kZSAweDBjMTQgKE5FMTYwV1VNLU40MSksIDE5MjB4MTIwMCBhdCA2MCBIeiwgd2hpY2gK
bWF0Y2hlcyB0aGUgcGFuZWwgbGlzdGVkIGZvciB0aGlzIG1vZGVsLiBUaGF0IHBhbmVsIGlzIG5v
dCBkZXNjcmliZWQgaW4KcGFuZWwtZWRwIHlldCwgc28gMi8zIGtlZXBzIHRoZSBkaXNwbGF5IG5v
ZGUgaW5oZXJpdGVkIGZyb20gdGhlIHNoYXJlZApWaXZvYm9vayBTIDE1IGR0c2ksIHdoaWNoIGlz
IHRoZSBjb25maWd1cmF0aW9uIGtub3duIHRvIHdvcmsgb24gdGhpcwptYWNoaW5lLCBhbmQgdGhl
IGV4YWN0IHBhbmVsIGRlc2NyaXB0aW9uIGNhbiBmb2xsb3cgYXMgYSBzbWFsbCBzZXBhcmF0ZQpw
YXRjaCBvbmNlIHRoZSBib2FyZCBpcyBpbi4KCk5vdGhpbmcgZWxzZSBjaGFuZ2VkIGluIHRoZSBz
ZXJpZXM6IDEvMyBoYXMgeW91ciBBY2tlZC1ieSwgMy8zIGhhcyBTcmluaSdzClJldmlld2VkLWJ5
LCBhbmQgMi8zIGlzIHRoZSBvbmx5IHBhdGNoIHN0aWxsIGF3YWl0aW5nIHJldmlldy4KCklmIHRo
ZXJlIGlzIGFueXRoaW5nIHlvdSB3b3VsZCBsaWtlIGNoYW5nZWQgaW4gMi8zLCBJIHdpbGwgc2Vu
ZCBhIG5ldwp2ZXJzaW9uIHJpZ2h0IGF3YXk7IG90aGVyd2lzZSBJIHdpbGwgbGVhdmUgaXQgd2l0
aCB5b3UuCgpCZXN0IHJlZ2FyZHMsCkRhbmllbCBDYXJ0ZXIK
