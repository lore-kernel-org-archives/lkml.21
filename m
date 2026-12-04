Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380292;
	b=qZoF6ojKfKZycxP0ny4VUKpbBqtbUadSvxs+A8Hd7dQugAr06A5oRTdf2M8KKHkU1MWi
	 cRX2ocCrqZ+pI9CTHky4BIDyKAwL8zcruGFpqyx3kzD4d+a+YM8EK+L58fQg3jri2m3b5
	 JWIL3XYlfosXdpllnfzplT7hIc6yMtksOqM28BmyUOloI54m+aKJ3gav2Cvcz6sM1XxGc
	 35cZeS4cCc1SLO88YpVEx8hPZhaw6gPDKln6CCr/h80G5HUL21LIU4TyiI+b1NtvMnm0u
	 1G+HhnnQ/h9evoNmX2fADTGcq5XUXd0Fs6tMUapso0Ju4oNJDae/M6c+HFVLHdLzd/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vYiwCwRzKlJWu+G/WliIKrQbSsZvtnxNf1vVy2+WXos=;
	b=Ej3NWAjLpv1Zc6BfUgmDj81zMEkbLVjirTSulR1Irc6YPhvSUnc7LJp0Xwa9ov5wh7HZ
	 aZEQnbAZAjyyONOujGuM5LMhNdbNmgssAsG0WH3MCzqERfVKsXZfTIITY5x3V+kPhfY6d
	 xr5YE1evRRTFeyEqJbSqYfzbabVYfCMMGkup3AwV1DoX0LuFP5OIHkQy9664AN4TtZh1k
	 MhVf11Kwf/WbdJtuySVkxdoV2fzHdGmDz2gUXCdaH+N8or6RJBb+1It9HuybKoWevZKns
	 QnY9F9q9RQy152NKY5GcIvSab2YUDmESYBP/7KUTWdHW7jDhhdjjmu/EmjLT/ZFH7lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=supxqnMI;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB5C606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB5C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=supxqnMI
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38747f42472so1260567eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1796380291; x=1796985091; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vYiwCwRzKlJWu+G/WliIKrQbSsZvtnxNf1vVy2+WXos=;
        b=supxqnMIqyroUFFBP31PG4lQSx/rKzegj62XX226EnLbQsnjondgmqyKz4rSSoWQtd
         atsXaX5I+nPKhQasKf3Vt/xfng8DqeBMreHsLMQfGq7zQpRIEthOYQOP5BQz6W6z4Wl2
         bRe2ykvtcHqs7VSwMcTDeWK/gkE7bljRNoICMp9keT7Ry/YKxYP5nHQnBd8mG4Q9sXon
         imo8SfL1gcNdKOIKB9DwAVP4iViLr2oORdr0kp+q/8nHtL0sm2ve9JhUfFFjamucJH4k
         ubtgAjN+IlHo8MKq0b6bQC6yUt0OjxMCwUQiI5I/SNFh/LgfMm/u4H6TKd4oQBdThPtZ
         P4lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380291; x=1796985091;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vYiwCwRzKlJWu+G/WliIKrQbSsZvtnxNf1vVy2+WXos=;
        b=XkmK8dfwGP+pGuRe5/X6nEdyT+AFpEciYEsimc7YVsBsrRbDT3YG5eey1Eu9SfgEvv
         rHyte14OlcWC+j6vUkZ1t+ESrrN6RwVdVNCCAKGxKvpklSarpVrgnNdQlbbxADthrUK7
         nsRkhIL+OARf76jdFwF5O01DxJywmfPeR9W0iwwbzVQcDjZNmrrVCnHor6r+BpuRYpF5
         I9wd+mpCd0h7lt2PRZGbgxRoei8sS9hNMgdy0os1Bp8zndxPXmlY3CjVYI4JjnogDCAg
         4OyEF3mQRL3OvBOn74+9/v2o/y713jx5VC1A2j3ZR1De6IZDyB60KL8YZxYvZWhRW6bs
         Lamg==
X-Forwarded-Encrypted: i=1; AL+hErGWq5K00Uxwa9J5JQuYixS7OrMIzWLY5AFOkvdZaU4RSwjninHE7zdHBRZX9H75+nQX8klTirDdrmqH49w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/V6cwkFM4YikBdw/AXJELODLOi7w/CzNf9UrajzhK/6dJj4OES
	FmJ4ZDoBuoUajUkPAzPfC6O73psQnB0lnjEPdQjdmO9fHwa+Y7b5OkPZxRMKH4d3Hg==
X-Gm-Gg: AZFdTZc6NdhIZ74Fi3e3OwW39K/WwD7lzQm3MlS4YnV8EVucpdgoDZusElXW/mHrmCY
	+TnpntFlBuB8hOGjTdwxu85GFSWWp+bIQ1MyFcSRCsZCdyP2YGNtgsndu2rOf/Bi3TaV4gmSyri
	0INTnDChwY3Sr+5O7EcQCbdMimfpV5lfgxO2M5vQSceVDEb0sUVxaZLsnEHGYj44Y2o8MHo9lTq
	yxysGhuKjBikmS+TkQJbH9P3NV4lkk10KZPli9HFlG/YEhDwdbL8bSQ/RqGp7uvQybsH9BUtDBH
	mT0iXsJLeoLs5YYjtNqIxHOYBPR8RA2Uw/m8/aCmScgeYTNyCuGUF2yCJdd8wSOJXOOBK+3hJVA
	oNNXN+2vTgxWvjhvIH72E+aLFluwlJkbwXxx1r7G3Z9sTxtl/cpMMbrwJVub/vZbpwPTXyaKZuj
	Gpd+SYoG9CaYVT1RKFtSQJFDENGyjDVvocMbVZK3tB3wfPJJj/1YjK0UEnHsXrsN1KgSowmcv86
	bz+cVuqJ0IFibzgONvZ09EvQlOwW4UrTTLA25BX6YB0iJ4O+W0og3QhAg8QVRmiu+feVDhN8km0
	mHDpk7h55sGXiiqdhh/yuyuwZnTf8SUyTHGFMTG5
X-Received: by 2002:a05:693c:881b:10b0:381:6ac8:ef2e with SMTP id 5a478bee46e88-3875219ff2fmr1741144eec.25.1796380291028;
        Fri, 04 Dec 2026 02:31:31 -0800 (PST)
Received: from [192.168.29.54] ([2405:201:4019:32fc:3c55:6b24:5147:322b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm9383608eec.10.2026.12.04.02.31.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:31:30 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
Date: Fri, 04 Dec 2026 16:00:47 +0530
Subject: [PATCH v6 2/9] greybus: operation: arm request timeout before
 sending
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-gb-uart-transport-v6-2-668b333ae71d@beagleboard.org>
References: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
In-Reply-To: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
To: Jason Kridner <jkridner@beagleboard.org>, robertcnelson@gmail.com, 
 Johan Hovold <johan@kernel.org>, Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Eric Biggers <ebiggers@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, 
 Ayush Singh <ayush@beagleboard.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Uladzislau Rezki <urezki@gmail.com>, 
 Markus Probst <markus.probst@posteo.de>
Cc: greybus-dev@lists.linaro.org, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-crypto@vger.kernel.org, 
 devicetree@vger.kernel.org, Ayush Singh <ayush@beagleboard.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1465; i=ayush@beagleboard.org;
 h=from:subject:message-id; bh=m76EZRWmzOiHgo7n9ySwzlTuqYrthy65kfTfv8A0jyQ=;
 b=owEBbQKS/ZANAwAKAQXO9ceJ5Vp0AcsmYgBrEpZh4nW2uZ6XbVERapTY4fjScltJKz1AdTvBm
 3pz1becKaiJAjMEAAEKAB0WIQTfzBMe8k8tZW+lBNYFzvXHieVadAUCaxKWYQAKCRAFzvXHieVa
 dPE7D/9JHVwqUwiQIz0N5uKbgW19Q1B6lSirinMzRc5/75NZjwzmB9T2L3xlGLjnULaesyqhSqN
 mVFC7NR21F5MPnEAmkmJAdATD5ndklm40bOARj58Q3kCoo7t3gcskUnPn+LEPWxzeiokxuuBcYz
 jEW5xhD2ojEXlUNy15fb4VHPCj8vwiKTxJAK+q6YkLXHwXsEyMbn3KMhx+DTbChCEknUAQ5tlBi
 pwn9XQJlspc0X14vuI4TgfKzEB3U0bIDZxItonQ2itNqn6ysbe07ket7wxPownu8GwAeaDLnzlW
 5kwI5qSROYjcIa1u72xEdymLgeKs7IZDq3V5dArLo7U+XI1GWMUud22V3zBre4vjk62sBZ+f9+v
 kMecJ1a0ErRsyii+jYcvCsSbfrJg5tkGKdYxtme8B7ZqxJbukVDMzlF+sNy2ttn5CUbmpdphOqJ
 wloWF0IOcWQkblOd3bSSqxmvk523DXLwftdQW9XTE01WyjyoWh6xCMvMQ+n0ONuPjWXBAf9kS/E
 +JdOfgbraAfj9zPqlN9CJ0RsLro08DRDnfLwKFij/hSB0PFTc0l+iGaf9a2f/evPHwOa2/1nyYm
 H4+seb2QtYUgOfaaAjzE7Eb/f5baaxw8rDQ/wT0fCmtcIh9oH8QE5pCEgtY4RgCAJt4Xn0x65+Z
 BLQDR/mLomW2OzA==
X-Developer-Key: i=ayush@beagleboard.org; a=openpgp;
 fpr=DFCC131EF24F2D656FA504D605CEF5C789E55A74

The host driver can complete a request before add_timer is called. The
main case for this is softsvc, although, depending on which transport
is used, there is a possibility that response arrives much faster than
expected.

By populating timer earilier, we prevent the starting a timer on
already completed request (which would then leak an active timer on cleanup).

Signed-off-by: Ayush Singh <ayush@beagleboard.org>
---
 drivers/greybus/operation.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/greybus/operation.c b/drivers/greybus/operation.c
index a9eada39ec79..cac3b0abf62b 100644
--- a/drivers/greybus/operation.c
+++ b/drivers/greybus/operation.c
@@ -786,18 +786,23 @@ int gb_operation_request_send(struct gb_operation *operation,
 	if (ret)
 		goto err_put;
 
-	ret = gb_message_send(operation->request, gfp);
-	if (ret)
-		goto err_put_active;
-
+	/*
+	 * Arm the timeout before sending: the response can arrive, and the
+	 * operation complete, before the host driver returns.
+	 */
 	if (timeout) {
 		operation->timer.expires = jiffies + msecs_to_jiffies(timeout);
 		add_timer(&operation->timer);
 	}
 
+	ret = gb_message_send(operation->request, gfp);
+	if (ret)
+		goto err_put_active;
+
 	return 0;
 
 err_put_active:
+	timer_delete_sync(&operation->timer);
 	gb_operation_put_active(operation);
 	gb_operation_put_active(operation);
 err_put:

-- 
2.56.1

