Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709230;
	b=2dk3RKLvfQFp/OIqenmgpa0+N9mbvyC9/o6Q6IInBZZ6zpGm/l8RB1SSL+ihpvBEmuX8
	 tf0o8qcVnl8IDLn8pW0Xg9K1hZhALxJGfBY9Ieg0IbOE+i6hgfT5e86vc37MijP6o2M0W
	 hGaFLQTL413lc/Fa8FET8Ku8Fwd5NEaQNrpBywaYI6GP9SmjfyDoUnkvfTe9pQfZhOkgn
	 5vrrfnCX17rqz8rqqvK4D6OQXqBYfdQIn59rtgfYJ8ZzLEz6YYOeaLZupm1Ra22UF+vbR
	 S8efE24hwBWUkcwqkb4hBug2DdkkRvGgCW7YMJg2AJYzLAg65hBtlzBd+zcTaVEfU0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=GL+DD62Ll2wM5Ex8I+8G5ARw8afTtWDikVhM36cvtlw=;
	b=jipj0v3wkfWWQeJKp//GTS/XEVcRsXvN7pwaGlpp6sS9ep4TKQWEjNM7TVbZ25dGmEKw
	 ltjQrL9AzzNcpPVdvdX0Noe3FuY2Mc0txrbpHCj7HcQUxMXFYFTFVxj4QAZjsaCEgW40a
	 ArKKzXuRAzD7J97vq7DhC6hgAQ2SVYo5vUN9zpz6JRQZW0kEQQW5wechZZPqCYV+6WGyX
	 9L/B8Z61C7ZWthA8CD2TRs5ujpPnYVH/xfFeCQ/tJlfohJHh2FD7H3yMpRe5Ww7R2dTZ0
	 j9MS99eEnEbxjhwC4cOh7oztW1KoGXQ+BptTVhunPn1FV41snHvI7D8TQa8/e78ZXRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ktji0vn4;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A15F606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A15F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ktji0vn4
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so1189587e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 21:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796709229; x=1797314029; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GL+DD62Ll2wM5Ex8I+8G5ARw8afTtWDikVhM36cvtlw=;
        b=Ktji0vn4F5IxdHQQCTXK2UF5WCu0lbHrx7XJKXnyQlTrLQjMEhaqFZu6gmX3jkbUNX
         9Eqgrhibu/GDk/NOWuZ3UgcFB9bY9slgxJjL8+8eSAI8YPNT5jtch9K3e6gM8jtEGsIw
         87Ch3+EKNWs84h3piSMXNEi306aCR0ljQQ7ETI29dtKhUf17T7QOwExYgc3PQ5If209j
         44y0pBT153H/UhPBeP++Utl+Db2B8UFWSIIHxdq+nWkOQNF6GC5EnNThnLdYocStsjAM
         x5HWqkls9fnkvqwIZ+cV95DBkSvhOytqxXUCJ4fyDg3Ly4pMBVU15eHtsubz3tP0zkcY
         KANA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796709229; x=1797314029;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GL+DD62Ll2wM5Ex8I+8G5ARw8afTtWDikVhM36cvtlw=;
        b=05a0tnwD2qQMpaxlBUjkrjtQrm1wPY9Q1Swmga3T050d0sKf3f+II1ZzLs0heGCTrE
         lHKFS/JcGSbx8EanFFVmv33K6D9YWhDoWWhqBsjTMJOuu1q7jlmXku2k0ntQSNgKgWq+
         TBh0I3KXFeSbxniucgBGYa2bEz/eg8TludOwggu3gba8AxWNmPm5Hs1SWm1KQmjcLv3J
         3NA8Fr3WnObmgR247JKxH6JnPa9m2+23/9bz+98iHIcvZaxVY+Dj74iYBrfDlfq82APr
         QdACQGuA4+1Fo8BfrU8ck1B+5W1oNX5sBL0b/o+Z4hCUICWD24GZjDm2DnC7Kw7VieVr
         s3KQ==
X-Forwarded-Encrypted: i=1; AL+hErF5O7hg/ZnuICAxK2BU5FxiGcMboicKZP+TCLwwlZGqu0fSjp8K/VfQwnjWl+s/pfhiy1JGGu7bSu/W/mM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSaJN+dCWZJ1mDvmORny8omqEc9tkeoGCv49Cm2GlymO+9iJZv
	hH6k1EDbKMeNXPinA5VIcFZBTe0/yn6eiO0x9u04Ek49XS0+3KMGvuz6
X-Gm-Gg: AZFdTZcIl6RkVUxnww8jywwxz4PtViQHdtZz7p+tH2A+n7Q96m4efShrrDfE4HPFH7O
	SZUDFTVbAx5A5cDT8civeFFGzsU37b9cwigaJpPjnDs/JN/kv5mKH+y89AjUW7BRIDBAoNj9lfJ
	sI1ukD9OAFWi0wFm/O521O5WerIItSwOrFxouZF3rU9X8TT+cYgaVU1Ks2h6MqC85G7d28fefmg
	bbzUr89+lamYWxkeqZeYiiNRfZtrIN79K29qj6OF7T25N7qkn4/qBGdUr7OSiHnFVJVa4EqR+Kp
	Y2sTrxfM6+ecipORyuDzP4fDnUODmoPQIa+ANl2TsfPW5i7DM4U5K3Hycj66N41/tcjxEudrGIz
	qjsNt3wx7IMSxlR/geIZh+Ctq6sCAJrV+idb6+cq544gr8FC0KRFrOzog8+1yqrNqmWy+29hz3i
	QluDKoeb38/3h/SpV9zo1GNlrUfc89R4PIgqu/ADhrHowwylISQqS1MO3JiOM5fRJcyk9LlCFeu
	kJoMADbDINHhlE/rz1KvxCnJvdqYgGBQFYgK2BPx9aYx+6ZHHCQf57M+yfXR+afXjLs6Ge5UTlG
	G9bNEX1KyB8zEgztai9N5bcW2ynevciWRmIjZm5nJU93WyV2TTpsays=
X-Received: by 2002:a05:6512:12cd:b0:5c1:445e:280a with SMTP id 2adb3069b0e04-5c3861669a0mr3006487e87.14.1796709228442;
        Mon, 07 Dec 2026 21:53:48 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c391b01c3dsm2304881e87.36.2026.12.07.21.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 21:53:48 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v6 3/6] clk: Add Cortina Systems CS7542 clocks
Date: Tue, 08 Dec 2026 08:53:35 +0300
In-Reply-To:
 <179669055753.4.13751204587311899583.cs7542-clock-review@gmail.com>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
 <20261129-cs7542-syscon-v6-3-553dc4c01460@gmail.com>
 <179668337328.43109.6911296838204536087.b4-review@b4>
 <179669055753.4.13751204587311899583.cs7542-clock-review@gmail.com>
Message-ID:
 <179670921536.5.7727062866260949945.cs7542-clock-hardware@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Brian,

I tried the split provider on the Almond+ with Linux 7.4-rc5. The
Cortex-A9 global timer came up with the early APB clock, and the
clock-controller child bound later and registered all three PCIe gates
using the MMIO enable operations. Both Wi-Fi endpoints and the xHCI
controller enumerated. A direct read of the USB disk raised the xHCI
MSI counter from 195 to 202.

The shipping Almond+ U-Boot reads GLOBAL_STRAP[3:1] at 0xf000000c and
indexes seven CPU/APB/AXI rate triplets, as does the vendor kernel.
The board reports strap mode 5 (750/150/150 MHz). The global timer
counted 299,942,167 ticks over two RTC seconds, consistent with the
150 MHz APB rate. This did not measure the AXI rate independently.
The registers confirm that bits 10, 12 and 14 enable the three PCIe
clocks. The 24 MHz SerDes PHY reference is separate. I have not found
which inputs feed those gates or the PLL/divider topology behind the
strap-selected rates.

Would you prefer a first revision that exposes only the verified
strap-selected outputs, with the three CCF gates deferred until their
parents are known? The PCIe series currently consumes those gate IDs.
If a gate-only representation is acceptable in the interim, I can
keep that dependency in the combined series without assigning a
speculative parent.

Thanks,
Fil
