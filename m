Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555592;
	b=XzWloTrM6jOeoqeh2V+Lm3U1JaRWNFD+slRJ8udz+hHpu2l3PbeubklWL2g06ebH0ML8
	 Rpku1cKJmlxnHc+ySOPGNI+TH4dq+JZU5eOoyKC27Z/2nUW4ISEn3zxfM/itKqA0uHkQ4
	 2TRe8M3O8oh4N64Z4f5fIstpe7RhZjzrdQbGqAh+r59CeLiCcUzQReUBW8hYf9UcTLU9B
	 FX9viYTuyFjXM+bOIg4980bsbVWiFiD1wqUct58T9sOPkM66XXNfkGmlPoKpAkoNWipnK
	 Ld8fbd18IXSGuwB+mDz1b/1fUi8qQ8SnNoZGAw/vX55FCuwa5NPxgM0aD+hVCj9or9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WmDy2TAmaUUTM+kWh/oCCG1tBuWGWOiwCSnsqWK15u4=;
	b=jyLVWM6hyojsYgb+1N+wcVZI+Koy036Gtg7ifqssSlFvn5v24pHIqudxTvqd3n5NPdbR
	 4k3ywQ9OnMLVJhewFKiY191EdJFAhrxXGXvLT2HlN8Oya6c0Ci5v/qJmXofr8W3xWkuiZ
	 oJlhYyWIKkYxfvcPGufOZg+lg4hf3zWLH/H8YQHEi64DHF1INJZRzqSyixER+2z6iOO43
	 gdteXgWJF59bzRacjnrJnR6V2i+1sOB/roUHZLB83aL3WXEOL5VFnFElMSNDpy2IH/aMu
	 F1ttJykY3cqcXPY5aoGnC0l97ThIIDXqAUA/AXjrM0Ou87yqrurl9KZH1lcGVeW3eRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5Kh43zy;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0D0606A323
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A0D0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5Kh43zy
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1847366c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797555591; x=1798160391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WmDy2TAmaUUTM+kWh/oCCG1tBuWGWOiwCSnsqWK15u4=;
        b=D5Kh43zyRleIPTEvL8nEAJ7EevjhvENj3AZaZ7zbcKiQPyfmQ9qlv2yM2aMVPjimIN
         pF9w+TwrD/e6tgWPq5TveNxr2iRISXxnLhFwB+4c3VOCWS+tJxIPqb28AmVMYI8GcXUv
         olJ09aeAw3CFKezdrBuLJESt6J61E6wY+dTo+6/OT9np9YnZt+792pY/JWZ1WPrjNl/E
         kzork5mdd4mSljh/+ynd8S0HA7wVqhWZ8P1IFDt/cNaepl2iIC7/PBUf8Sk751vLfvC6
         sXsZ7FqwtrAWj2Fd7YMkVwfg4EmFIAytLCDNDJL+24POzVzeZ9zNIL7/PT0J4pY5jpFa
         dKiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797555591; x=1798160391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WmDy2TAmaUUTM+kWh/oCCG1tBuWGWOiwCSnsqWK15u4=;
        b=sYA6Gpio8yzaqmvNyPg9UOB2VPRKMIIlR4+btc8QGBN95M5brW4YGx7jQ3DzgCyVmb
         NWAeAGlWrjOlEsVrBm48zfjUxEKBSAYoFodWjP8aaRlwXDMGHeW90zhbElMmNqKvfvMz
         vwnqsDTCE6S3rD+JwLU0nbT3LwFyk+62k8WFPk+vUlhTuREACf4ZutBCen1taDCw12BH
         x56O1RZd0nYKHctAh5/X8i76pui8/OjfVQJFylTCMLn+HvqxRIZq5Cn7G5QaqBgJVG2P
         iNmL4fLEphfaC/51NiZvck1hKvTQ2/CPYFlwo3eW5yC9wRIFXmLc8GRrptiVMd4PkOuq
         X+8Q==
X-Forwarded-Encrypted: i=1; AL+hErFYUqrSGw0avJSksL4RnYGeaTsiKcDnMpdmYgpbia26rTHmJaPcWvNQ2iU1lOMdnJs9H1JUvZKvLb5SQTU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzYb8KvFBMD2G72+WJ7bbeudX9FZ+jHwWzYDgJAE7sQJ6j9rRL
	L8TWDxgbgDZ8R+18OizwqhwM70tKy5jbkhp9gn2zBR8AQwwP/ry5nVVN
X-Gm-Gg: AZFdTZfJJNERNANGzoP214yHj31lRDccuLis9RanNKwW8J94sEZ0csL3nssuRqxsR4u
	1ScZQD201XF+KqGGFVK/mlqdNhQMEUu4SXqhudAegrnpk+eYyAE62Z45q7LC6ZQ5DPQX17ceoUG
	0fA3xaDfRUxuPNt2LwB7sOhJ94Ifojm9RI7RUAkoeSMd1zV7kAXfZvrb8en8BUPYnxVPPBqtNWU
	KDQ+XFbn/Wz1VFtfeOLgNbuEJLmfS8m7kmUAbtKXHLFLZ22aNg4MfQtlvd5QaD+pHn7z54vU+F2
	Bnbj81FEoazxtrPPvpAnWAC0Zqtj6MJh3idrigMf/sK9BwdcPw0RFUpS3ZDqXB6vRJ+B51pI1/j
	O8KP+gN7vdfpd7doDPTnG+2y08FdLiRLM/AeGNOQU7qkmz+j+n3/+r+4AaV6CyFbPf4LffQnTN4
	sBLMvYcIO/Mk3irh8iyrS6U0JdPC65sb6Sq+XHpVLaM8OpxgEG+IhtUxxctBpfJJVz8DEQvkxGe
	ZrByE0OiSJLDnkR4qphI6t0Z+4J8dZZ4wDHVSjzCnBbnmuNUBv5zjw586UusZOiCa8SFRP5/POl
	MvPoc0sb3g5xuXUhYbdbKAPhWeVSGof2O798xLvhaV4JYUOUCYXFYZp9FMzVD8mghbBfEKgDsWa
	lnCvTGHt4FxnFKF02mcZ2LKDQKz3/juDZ
X-Received: by 2002:a05:7022:ead3:b0:1bc:def4:fde0 with SMTP id a92af1059eb24-1be98e6665cmr447392c88.24.1797555591396;
        Thu, 17 Dec 2026 16:59:51 -0800 (PST)
Received: from dev-oss-0.tail8d7c7c.ts.net (c-73-70-201-200.hsd1.ca.comcast.net. [73.70.201.200])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1be1836f8a2sm2382396c88.2.2026.12.17.16.59.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:59:50 -0800 (PST)
From: Qian Xiao <heyheyco@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>
Subject: Re: [PATCH v3] xarray: fix index jumping backwards in xas_find_marked()
Date: Thu, 17 Dec 2026 16:59:49 -0800
Message-ID: <20261218005949.2553917-1-heyheyco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217164936.674822be2fc3d63fff4d1979@linux-foundation.org>
References: <20261124213424.2224554-1-heyheyco@gmail.com> <20261126190847.3064508-1-heyheyco@gmail.com> <20261127222110.3755894-1-heyheyco@gmail.com> <20261128191203.6d8a42b8a55809048367f903@linux-foundation.org> <20261129235255.848478-1-heyheyco@gmail.com> <20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org> <20261217181132.2249852-1-heyheyco@gmail.com> <20261217112009.145e83b7afae607c5fd862e7@linux-foundation.org> <20261218002134.2529324-1-heyheyco@gmail.com> <20261217164936.674822be2fc3d63fff4d1979@linux-foundation.org>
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

On Thu, 17 Dec 2026 16:49:36 -0800 Andrew Morton wrote:
> Sounds great, thanks!  Please prepare that as a 2-patch series - I like
> to see the selftest separated out.
>
> There's no hurry on this - mm development has fallen asleep so any time
> in January would suit :)

Sounds good, I'll send the 2-patch v4 in January. Happy holidays!
