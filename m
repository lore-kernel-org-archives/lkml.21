Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364191;
	b=wO+f9UeCZYlzqJwjKUTxE9UcQDyim8AzeikA4KOcBFYNkeH9VwmBtARwzEmGHWHQhZF9
	 yLRkAudhSn3N6v0MXShn/IpydQL7YrTnQX/pcvHStkpnIhuWnDnTnC/JkU+IO/DEsBjqU
	 vWCm1FfnGh8qKT2f6e6vkxVKH4KTrA8VWa+txLA8g1hyjc+gVKXAj1ma8yOLA32W4pykp
	 KpxsfZOt2tOdX1p3/4Kndqwo268qlIqrUc2yo9WlErrFq3UIU1+4YvITSNDFR5K2Mh4IV
	 OWZFlqA5FXf9MzZk0I0agTyHg6zs67SM6YIOe2KI+ueGvcgbRKcHU8FFqYfpl6QLdDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Oq6tHlO4bgcZ9yO+h+iQ37q3cn9sNwuml1wVw3SeF0U=;
	b=pveG8fbPQr3b7BP3t43ix0QrrkW3itcnh1Zhjc4LTWyA1wAD5hhVeRf10TdOJbyaQYEZ
	 w4yRw/n4pH7ascAIn0CDxlWe+uT1x6rh8pp0NltJ8vYKPcocgK32lPRNuz0BtprflztJ6
	 9nbWxR//zi76nq9LWSfGliUQPVEJursBubb02+fedsTsZrfUX0Aguz6p9cjPwDfibCW1u
	 kCVw6s+HfFgEEREvuQgHpr2fKaeCldOFZNrTJoEB1LYMYhGsSxNGXikZFmDwndCQGCcK/
	 h71PvSMDmCLoFxYRmAjEJDDKbz0PqdNlNBGE5RWr7koXchuSlNHqiSa3rlOyR1ctXvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNeEMX6g;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2355606A33A
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2355606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNeEMX6g
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-36f936424f2so91389eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364190; x=1796968990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oq6tHlO4bgcZ9yO+h+iQ37q3cn9sNwuml1wVw3SeF0U=;
        b=rNeEMX6gJ0sAYiUYbVCNKXqXYbcDHnardWdTa5X/Sa6xwvJfinpwFU+5vRRBiPvVc3
         upqvE17h9T8T1WYuqeym6Bl4h+MjxYslf11or/zq+Ewn5grHpFpDJKX7eQLPXzKUyN2B
         CYVVkgM5byL6CqaXQWK/G7uO4iYVMu8kPLfIfiaY8x/68RunlSnRzGaOSyAB8xUQCC6z
         pm8pBaHtRvQL9c7pGDM4oz83ke+feR+tdrWFchHp3cjqsAt2h+Fe4cIIZe9KpbmQo0wP
         Q03QXNzd4X/mBcuPJ5WImfGPK1v1u57Ptl0zhSwvNXSyYuaOjIPTWTUgi3xaaYDje6Ha
         FDYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364190; x=1796968990;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oq6tHlO4bgcZ9yO+h+iQ37q3cn9sNwuml1wVw3SeF0U=;
        b=yz2dBpn9Id9zR8OnnFSkj7qFde4QS3tEvSxnM8tmoyhuxumVrD9roc2FmyvkznK1Bf
         PGUsaFUdT5s0oNXSjCcDzVK/81fRdSFK+/bW2WVx9SFC8tTkYtEAjWI8pQr2Cdx8FoPJ
         SQkMmXigraZqypaxbn12UdPN8WMljX3zga1kQJ3zoLI4c/Jx6v3pSCe/VIhiICAlM4jH
         J4K0FhlrpmhKryRe96fND4ogMlent++2m1+dNHrjof+gFwD1y+2qMsmrV/jA5Nytm0dY
         mxJ7OkclrR1bJmoZhfmHS2B65ADXRS86+pwFIkrVnuvPzQQv7jJYtdk6xNjeUVxuFOFy
         NOew==
X-Forwarded-Encrypted: i=1; AL+hErFwl46VT4cqyPlWL9g2UEg00ETtL1srRv7N+8tm+LpzvUapLKnJsdtt9CciT1ILoHtUrOjMr4AByJfxNrw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CyKEpda28ac+hJOG+sYyFmx/Jvxpv71wUEZ+Lq1bmQ+kYB1J8
	+ziAvkSTOujr3x/N44jOL4WbVLG51D0RXI0vKbGtRwtUHClx2ZFdkUIw
X-Gm-Gg: AZFdTZdqxaBiuqB4JbH6QhS+KmPME71T3Ulxte/yw+seDzP6K1FcVOebeiyHdxRKLu1
	G42hlAoTT5EXiLtbbaA+pRzOXWwkKlBknPV3x/J4Ti1TxxB1W9ZqOtlaRc/0/s1WEyO2AASRkpQ
	NN3aG+25xNC6OC1VpACG8ehyeaY4h323BsUAD34y1QIRiUGO1REkXUdWdcX+GUv6y2Pb94UoYr+
	w2S+QNRXHS2xQl9NfKeVVGQR+doaKUgZJE0N2La2kVrVmlKTCkUWbhYPtOQyvXx6bavMgGuhINM
	PVNcAqaJThy5HmHE/glJQgPeTnvdAf0cOvujbU3etmXYaFHU0naRfU0lrssw6QSjz16d6nFe+Fa
	clZTJ6/1EkhQykhjwIDhVqZ+PsK/0ZNpd2iXMol6ebTF5FPkN87OZMuUq5O+pWLOLjg0fVOECzz
	IgQYyYpEYD74zEGr2dc21NDWRDP2s7oneWKLg2wPp/vhUaTzOR7XOQxE+vzDSZOn50nwLt1ToxY
	kvngPIu18+nF5UVqovZLNVpO9vlgI70ALTeTgvD3WyO0kaHjVX4fjzDFKiGBGSwxhICtQHFRBan
	a9uRkMjOdezIARtalxUpYejJ4dUX+QE5ZD93MZVs2zl9Vdd4OnBCOUs6
X-Received: by 2002:a05:7300:b214:b0:380:f32e:d257 with SMTP id 5a478bee46e88-387520b0e11mr1453148eec.13.1796364189584;
        Thu, 03 Dec 2026 22:03:09 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm3530760eec.17.2026.12.03.22.03.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:03:09 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Haoli Zhang <26031212468@stu.xidian.edu.cn>,
	Zhan Jun <zhanjun@uniontech.com>,
	Joshua Rogers <linux@joshua.hu>,
	Wentao Guan <guanwentao@uniontech.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+098cefc0911c68db5dab@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH 1/2] vt: keyboard: take a tty reference in fn_hold()
Date: Fri,  4 Dec 2026 06:02:58 +0000
Message-ID: <20261204060258.1916559-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202180556.4149260-1-zhangjiayi1014@gmail.com>
References: <20261202180556.4149260-1-zhangjiayi1014@gmail.com>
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

Hi Greg, Jiri,

After sending this series I found two earlier postings of the same
fix, for another syzbot report of the same bug:

Zhan Jun, 2026-06-02, where Jiri asked to use the tty_port_tty guard:
https://lore.kernel.org/all/5186FF3C10B2F8A0+20260602061539.1500845-1-zhangdandan@uniontech.com/

Haoli Zhang, v2 on 2026-11-19, which uses the guard in fn_hold():
https://lore.kernel.org/all/20261119024207.4075962-1-26031212468@stu.xidian.edu.cn/

Patch 2 here is identical to the vt.c change in both. Patch 1 uses
tty_port_tty_get() and tty_kref_put() in fn_hold(), which is what Jiri
asked to replace with the guard. I missed these when I checked for
existing fixes, sorry. Please drop this series in favour of Haoli's v2.

Wentao, thank you for the review.

Thanks,
Jiayi
