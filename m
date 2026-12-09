Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848681;
	b=Lh+jxsDH35Bw3Ui1rve3gJmWZj7Z0HuzzALAuZvTpa/leBqWmFOwsIS9l9NNMRjNS5hR
	 hXK3oGoiSVCgzXoW+hP8cRX9iwCd5gITogev04heYlYuRmiMY5g8Jm36s59WZt0yvYqG3
	 FMOmU8Qe7zrYi20wxQZsRENabdZfpNUy0NcsU9noY8rjTcc1dwtHjW6oqn4ODgRbldVSF
	 Esy6CwylSK8SebHJOLIv8mPseO/Hed2ywy4+p+KKJUqOAUnIuJGX2KZ33rYFsdaDFhuth
	 mJN7xGF9EwHDDNWeNOBnBBGBbZYjmUDVHK2lXbtLvDzwFr/Y1h58z6pWwkLXJHkMa6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rgfSFDFNgOX/azkXy/NmCSpiJmM5kHW1zaee3u/c6/E=;
	b=myoIpXYwe90k4VCZnXAjro1xHC9Nqgh8A/yhRwgDqh3EWpYTDTti5KH82XU3PRhRZsEv
	 UqSQfj+N8CWq8XtEdS7+w+XtqlU5+fAudNYdWzk7mU0c3v8emit9pNuaPAXWnrznXePQz
	 C+4lL3XfMhzFLHyLZkF42VvSS5veSK3Sb/Qc1mQ2oGsC2a25ND+EE3We192TlWN4tJuly
	 6NwDNFjh6uHI+7oawK5B/Ar9GpL9IcopuL/P+r4KY6zxc1lHFXEndu+6yKmOzQAVFwRnF
	 fM9k5xc9KhNVz9exjQSt1IBcfBD0HN8P5idEFai7/iC52rSqlSAJuqx+6+P2RqtBvdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RCXhaFZ2;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A442606A685
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A442606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RCXhaFZ2
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a7a3b29c11so893935e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796848680; x=1797453480; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rgfSFDFNgOX/azkXy/NmCSpiJmM5kHW1zaee3u/c6/E=;
        b=RCXhaFZ2I7jCsJgzZIT/7p2Ph24n63MnMpJPbD5xGOXu5+hQVVyaXUlzxoWovDwhSV
         IaIsYP55wsifUyF4KYki+i8rDmfxRUElQCn/940m9Skph/SS//VeVS/qWr87d8eB+oGh
         TKEB2XBVx6zQxk7fYjq4vulWbXvpUBBEyZl1UJSoe5PlALcH1Up3pooF+sLQuba3OcgH
         qMeCJtyr+3FyM8WQUK6hSpo0I8UHOzttbOxYBzBXdO6gG8nN3s6y6qgJ+wvQilGC4ynp
         pk/QRtCG4LDt5Lev4IHc/TMfeUtkoNScUCO7Fss+89+YvxHKuPneTIoMth4JbY5plpSb
         rpsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848680; x=1797453480;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgfSFDFNgOX/azkXy/NmCSpiJmM5kHW1zaee3u/c6/E=;
        b=lfNrTLxjTP6MErH9CsORK1GuM68UTo/U1cDv2w5WI0zY7bM3S0Pk3Ejd7FQ9YN2L/K
         fjK8BEQ6ENwpm4wNVdg8IRgFf8wRoye0HV9IwjuXdq52mQzYEuDYovduAsM4xA/4Dz0Q
         +RvKy3+qHQT4Hezc/KRlUfxuNHUiBKV517SvsaEhlJI/cr0HPqiyHxSXzSyb3xMaUqLu
         lS1onT5CDf8aKLN9Jb0d2WyvD2WrEm5gS+95qKM2bXmMjXQ2avnG6ocpw2yarxB03RuS
         xXYzD/ykoHBICawgB23PZwFAuiVTZ4zxbZZrgUWEPoAM+mE7k449y0pqWV838+0KkSkZ
         Ck8A==
X-Forwarded-Encrypted: i=1; AL+hErGbSdms7pJGyRr12JsihTzdBc4PJeeSuv28ffpesNe94oZCuRUo/pZxr6B138PBZYcFfD8PFpTFMsKwtcM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LErADlLvkW7uic3k1LNdplC870J/BFYdsCT6+TUhdlV5LDpgx
	IZ8eF9lqEwlL0Z0bkqHbxlL4urNTcLvCnTEKKjzi7W9p6FNI+C7PxmW9
X-Gm-Gg: AZFdTZe3g1fvjJkCFoEa5UZvmGRdyh1oq7z8G2P/lT/94ByOQwqDSi8KZCgqgismjWi
	jkpWV0m02pj3oz74K0iSGZe/WAvUq6RenJUG7nvb52rKR05Qsvd1Sl85HvnwxdLXoCC5sCQ3J4L
	CILLrkuBT6zZ5W5aZLDC8rtWl0Z3Fc8UTqRL8BaexAUckRXYfVnopqLoLXIr/ROT4qxDZ+dx29p
	Rw59l3x+VT80SNpfAStbNNpOzfnitOyUaKhgxSz5tZBupRhW+pLLcIscbFDVVPrOIydRPsyoLBn
	inYEoao79QMymnr5OsgaCmBzMQajmP9R4OuJzQFUxJNTw3QQjeC6ryr4AO7ag1MHpuXmtaOU1ii
	UW3rO0uhNo3/UwgzTYxgrq4wlCITYp/EQKnpnSOq8r+5+q49Hh3ggdoXAz/weu3A9Qphr8OSs/Z
	AUJIBx10QKoZQUVdi88Jfb+Gcqhp1UBzjfzivIjGJKAWKSGf5Hq/Tt8HCEhavP2wfVEPLnNewqq
	fD8KS0w/Oc/7QsMXAKj+qYezaW6MVH3hZk9SwtHowgYPNZvO2CbSSIUR2XTDjKraIFZ5kaVVc+r
	CdPnuzya/LHPL9L1ocG+0hs6qFJavCrFXtSKLSPscPhKXrsovHLIgtVt3yRBDxcQut0ZHSOTMyq
	cHfGYdXttoZ5k0l8LB0grboKj
X-Received: by 2002:a05:600c:6a9a:b0:4bb:7ad9:301f with SMTP id 5b1f17b1804b1-4bc0ef1e240mr49999625e9.2.1796848679701;
        Wed, 09 Dec 2026 12:37:59 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:68f2:6f42:948e:cabc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9bccsm1943875e9.4.2026.12.09.12.37.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 12:37:59 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Simon Horman <horms@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Kyle Pepper <cochcoder@proton.me>,
	Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] nfc: nfcmrvl: free skb of deferred TX URBs
Date: Wed,  9 Dec 2026 23:37:56 +0300
Message-ID: <20261209203757.29128-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com>
References: <20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com>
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

On Mon, Dec 07, 2026 at 11:29:01AM +0300, Bilal Yazıcıoğlu wrote:
> nfcmrvl: free skb of deferred TX URBs

The Sashiko review [1] reports three issues. All three are pre-existing
and not changed by this patch:

- nfcmrvl_usb_nci_send() leaks the skb, and leaves tx_in_flight raised,
  when usb_submit_urb() fails.
- nfcmrvl_resume() and nfcmrvl_bulk_complete() test NFCMRVL_NCI_RUNNING,
  a priv->flags bit, against drv_data->flags.
- A TX URB can be anchored on drv_data->deferred after resume has
  already replayed the anchor.

The first two match the code. I will look at all three in separate
patches, so this fix stays small.

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207082901.75050-1-ahmetbilalyazicioglu%40gmail.com

Thanks,
Bilal
