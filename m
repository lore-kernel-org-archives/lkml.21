Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367969;
	b=04qD7Tpd75EpfPvnHcnQYLa+C0jS/Eb411NuJxh+n8zj+pcPRqHSIrBwgDMyR574N/I7
	 cfWay09fwHuAWnR6modSWlZY9gPhXxxRP5AUpaNBCCsNSgfGbNxymubZvlmw9bpnZ/j4h
	 zu+Zfyw79ESsoj2VgxVDXPxNFWt/VH80b4YL7T4JWHvEL1ohV0jdmEjds6CmLAMXsXJWa
	 ctRHosisH3Sx5MsMXIEvHM/eLSVhjrtVFqLXb+9O0Lo7fnJU93XK4zjGFAt3eCtJCPwBD
	 O7Ehg/ImzURiIPYDpo+1zucdSOLgOAq6L1+i0yTLY9P4R4HA69k65GCVUCWwdZTU9Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PSMmSm2vsHEi7nY/uP0whBCl3ERx2eu+ozPJMPn0TQ0=;
	b=euqftUFLpUTFg81fP78JmwQte4Shad0rhtJ72sMkAQySY/aDrMWjcz0ay0bEl1fPOYkn
	 hxzLeJrhScjEbiDduNoW+BqK4sPShfrEL0OYiIhXNbc7f2fKZkEveuSLirUzKFwZSNKr/
	 7anTQKSxKpFu/A7V/xERr151n39DAOtli5hZmrblqNDwNuXe7A+SBFOR7Ui4qh7gEe3kk
	 r6Xqs/ZrQ0+0K0grPWo6s1dHVvLvLHEL+USHCvDhyQvDjI6/yUP0rv+iKVPQRPvtES6P8
	 FfXdWZTy1r+lwoY4n197v0+hmQJa3va4E33yqd/1zlT1dlfKs+P9dzPRBfxef5rTJkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwK0Algh;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4F3606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E4F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwK0Algh
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso549673a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797367969; x=1797972769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PSMmSm2vsHEi7nY/uP0whBCl3ERx2eu+ozPJMPn0TQ0=;
        b=FwK0AlghpQjCzjkmSJ31RJnQ3dnKDXR1rpAyN1m45Oncpm1NqZ7Tuz8Zc6aZdIangM
         9801aNnOeAFm3IMAxnlJV87J2IYTlXS9yQnYgiQOrY5EtJv6iKFkkCFwfs9TMmpVeu5k
         MA6wOq7oPbVS5iHsxoHNOnf15h5XszzGVHtlTLVoT7OZpaWjyLrOj8KDzxYqodMw2aRl
         6fH1b9kybT6Rr1sYD7V6GNKEC9EEMhxP0SO6PXzCCG+GETpjpSytnaR68f/3N4JtD2PV
         +W5BdB6Xn1zexqTKd3EiCjlVCndezVQaF5fY8ffQNpbhxAZ/3Op45lYTxO0dzbEusq6d
         e0Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797367969; x=1797972769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PSMmSm2vsHEi7nY/uP0whBCl3ERx2eu+ozPJMPn0TQ0=;
        b=NUxpwwG0Whv19AmsKIgFd7ghsLu9LRImdQyfZpMSYK6ZBGyUfPLZ8PYSJLx7H9THhX
         RM5IiJkJqlUxLxWT0mPFsxaTJWkI3xB3AVVULG6YC1jlRmNUZBl2xzwdmFUjHgvhdkkx
         EeuD4iENnqKTHzDxf4r2ZOacH1MMGHmvTpXQnvPWcRlK50fWlMVmoALNVX5M4r9Qs5bL
         LW+8+CZ2BF0X7pWy3BqOKx5kGF1l/r8A5OJwTQele6sHEPcD9dfFZVqK4Wwa03CehQFf
         iMO7m3JKvAEVMs0lybsR0BI9OMhFpUuwBXZVPt1rBCD2ebdT0l2YMzSu4dUeFcz1oo7E
         9yuw==
X-Gm-Message-State: AB4q+uGytYpYnNANrHT8TWaimsDCJsC8Mz8V64dmeN7CzfWsO2kNdXLD
	c8VCI0N0c0pkg2hO83usOVSfxFbCE+xyDZaq3DKGqfyyo9UvV2jnO37W
X-Gm-Gg: AZFdTZcsMl/vGizaOvvaG6aIgNfISv87G/vSLDbzZ5pMVOrcEN1Q4iw291KJpOWb4un
	+qDSaiwcgoyc3qTA1wXdlnm3PQQq69iQ8njPzu/TcdcUV729EJnJvfZp1kJ6smWtq0eaXHfHNHU
	OGhaiHSX2Pz2hEAGIDrLTEPxmZCxLY1yYMdAxCvnppByi6ka85hX55UfoG/rl0E1G+Hbf+N4USo
	BWYTd3RJtSu4EqOLJbUA21ksMypXudugzX5rUhCM/Nyouvz1mf0DFwg+PgLgRbvQbOLFJaNIYHD
	kq/0oq9JIeQlM4SGYlI8Cdx15gsKmPM8IO1ueg+wzwQakLL3KS+jbk30WdAXM48IOUDJHDYXIDb
	7zIlGBkdhPH+YfhiMfjBCpIEUKfmmOBv9QP/X738sFJHatQ9/Yim9jRG9XEvzw+QQYnxXWBwQm0
	WliTzQit4knLCPAlZ91LlSxewqUE0bMVnPIh9ennXPjwtBaqbNqM6YGEIFpk55ekyIEjLlIVrMB
	PNr2p/F75MLk0+lSDVs21sPqfxwnEfCurNvybkDd8N5w3H79VnfqTUvfsxirRGrPnkls8jQeHgI
	X8vBMuyD2DCOfHGZ79055uFe32E2YIDnA8b8ydEROoFMejcPYrbdsJBd4mgbwEKTSYZ+
X-Received: by 2002:a17:90a:1681:b0:3b9:47d2:d160 with SMTP id 98e67ed59e1d1-3b947d2d1famr359054a91.9.1797367968690;
        Tue, 15 Dec 2026 12:52:48 -0800 (PST)
Received: from penguine-hp-laptop15 ([157.15.88.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba5881sm5938262a91.10.2026.12.15.12.52.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:52:48 -0800 (PST)
From: Swapnil Shinde <shindeswapnil028@gmail.com>
To: snakepilot10@gmail.com
Cc: linux-kernel@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	lovekeshsolanki00@gmail.com,
	pkshih@realtek.com
Subject: Re: [BUG] rtw88_8723de: Wi-Fi and Bluetooth fail after warm reboot
Date: Wed, 16 Dec 2026 02:22:32 +0530
Message-ID: <20261215205232.25377-1-shindeswapnil028@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CA+fxq6gUYJf4L2r5ENQAp-g9TUvQ=2XSj5w985nqdwSxC2Z1gQ@gmail.com>
References: <CA+fxq6gUYJf4L2r5ENQAp-g9TUvQ=2XSj5w985nqdwSxC2Z1gQ@gmail.com>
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

Hi Snake and Lovekesh,

Solved & Fixed.

I've already worked on this issue and tested my fix on both Omarchy and Fedora.

I've submitted v6 upstream and am currently waiting for review and a potential merge.

Warm-reboot fix (btusb):
https://github.com/sudo-WearTherinG/linux-rtl8723de-driver-patch

Wi-Fi/Bluetooth coexistence fix (rtw88):
https://github.com/sudo-WearTherinG/rtw88-8723de-coex-fix

Upstream v6 submission:
https://lkml.iu.edu/2612.1/15501.html

Feel free to give them a try!
And tell me if it doesn't work on Debian, I haven't tested it there yet and will add support if needed.

Regards,
Swapnil
