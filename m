Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939825;
	b=3wQEwEYNApUmf+urvKu+3RFaTDTtLRDcDasWGtg7tDSEsjuTf2DnXkVTR3HSN8gh46Ao
	 QukN+gObtt8zd92I4rSHwIcqXk8MTP1Hv2hWOM3eSurr0ULt39+FZm9lHPmJPFNe+lpPd
	 7IbKFQkz1CNZYRpFnVR0GYfO1Jsl4aPJ9HQFHHvbj+4zZM74boleh6lVqYYagb7Kg9Q9J
	 w6n9Sg9/ox03fgnPpcu7XPvEB5va3u81KklayBGDq7Eq1hlRG3EAnVypbTAkUHFUu1DRJ
	 AgdMcgwbv85G8JxZJ0pjJJgli82cdypwYav6z2yzKzpxRZ5gALsh40ox8b0hxqbslJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1jPrHHuDeS09s2AqoHxwgdLhkw6+dzY6Af1jWpRfgwU=;
	b=baDuoDQ0cw/KFpXufjFra1YWapscI/hrIGNXQqWJBuxQVS2z/cTDx1SJQBv94IqGUSAu
	 SyfpxlOHgWa7off9fbwz5NftI8/uELcQgwH7kzgY/97foRDYyOQrHE4LSYdDeUOnQPv9z
	 QYSHkT8tKSJ3herI+wqn3GpHNG8Yor4S4W5yZPdcS5CwGS3jy7++Y5RRDkgnN/xS38YHk
	 XlfskxigBtJfOF/4rjMglofc8Zyg3u5sdZ2bkv5wxY1njAehdh/yux4l386m7EoXEyF8Z
	 AGhUHkBhRU33UNyM+ihubWmvhGFuVqjgp4H1lnwyvIFrF1e1basltTATq93Vnb6pz3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmmwXXns;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AAFD606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AAFD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmmwXXns
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-49355a50d11so17947f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796939824; x=1797544624; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1jPrHHuDeS09s2AqoHxwgdLhkw6+dzY6Af1jWpRfgwU=;
        b=lmmwXXns6dkw+grk8Tu3dtMjPLNTlBYudR3MHanmts4eUN71fFkWQ9CutFAMGIh8mr
         Dhp9DAQFC1j9UYgOkzE2+fBrkuXfwFii9pZNMxBzmR4eBCRLiZy3FX/8d1sTBsPNTiR+
         RQERTJmYFfXrnrJzQ6KbiVR1aULd+iBGGdCAnZw+H45tcYi7vh+AK2nH6L6PWfmtkKEg
         TVuFWXGs9TsdvVkC/fu5S5dcE8tH3UGiohjPHpHkNDK3VothyzSFGL/DA8bXsZQwIl4I
         x2wFDM0nfaR3x4DIpUtMgKedfeOAwG0OWnv5qWeYi7iMaZ43zmLeUmDXdmhzSYSZPPt+
         Fkvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939824; x=1797544624;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1jPrHHuDeS09s2AqoHxwgdLhkw6+dzY6Af1jWpRfgwU=;
        b=MFzXUDmCFOGBP0MVaPffq5bMRv0lmlw5bf2OOL+SuI3cg9gkbZgeCUVwNB24uiYuv1
         E01evo3xb9xoCFdZa36Qdy7Me06nic5y4dxl3onFk1vXg5BlWWNQGP29tmBsLYgNMfqV
         aoRMSQJv3RgvmaFhH3A8EQZ5sf40TzSDcc3a3XzrJYaD5k0+UVZ1O/zDt8tP7aJdzK8l
         me1KDJfWsCBun7ZICSWOyG1I+6vPhDs+vo1lBJZfW4LlK2nlz6lSaUX5jWH6Ak/7Yv8I
         +MxV91rFvjmukWwZCKpeDKgR1Wr94JVe8VbQEJ9HzlyJgu8kUWMkgCqgGpmhJznandtI
         P7Kw==
X-Forwarded-Encrypted: i=1; AL+hErE0uPBIDTCcp2XVLjUyAuDwyrg30WLWKykcJuYvSHTk935s9U5C9iNCALEraSM3EFiOgvCbU/SUYl7RccI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtJdw1M7XLGP4ksEzudXl7oCX8kTc0Lhzpg+DGkXLLBp7RUnMO
	+IUV205AfzB1kSfG7FxdlEru1hO/7nakhf6ljoryqFc+VVytfIGjdDo8
X-Gm-Gg: AZFdTZfbenxZX3RcJnwawh/D5QgZcwuVdaATgSDI/FQvUNhugWx8m9jLx8MeSBp7dyR
	fddPI9dI4TC/yayCj+ihjFijflVs2AB664t23+BEs9/4u3+ciOFFN5TFA84JPVW7QeA7d2tcRCn
	Q8WPVhdwUxVVj6FPBGVs+ITqmIleHpG3JXQWPKQzNA1Jm9Qv4Q4aoz/cYvWTbFmu7yhpJc/oBnq
	Ze5El2dZEZmct+0R495jKwJ/qv9d064PaxPJ/oMb1Zu0n+fK7T9p9sltX+QP0Fbz2uPK0UdrSav
	8MqctfG2cx89TBU7/WrtVBtA79SOZ1yXqdhNXuY2i7NSITlvkcIFFcE8Osq2ieaDb27A7uhMGlj
	cSLgH7y4H7WAfnKysYOxix5hmDxuQv6A9QYkjkRE8hTpklSeUfUQfWwLvWE4wXyjju5WmQTO9Ph
	K6sN7ozyHm6Dcp5jasCkqS7h2onidqD+LKGaTgcytcI99BUOMhwOSvpkbitgDntAu0Ezs2JEf9B
	A/zd8GV8BxHuWPgKiLVmw9QSFx+c13I5WsY383nNUaEX/OZdg5QOcgtY5pSboHHaVX2nFlLcMYa
	W0kiiPaisMJvOu7JrnE194LMX/2GnQBppKqjNKHpyn9RgAc6xCAgmEMNhfWcb5xSa6KJN45ZOV8
	=
X-Received: by 2002:a05:6000:220d:b0:4e3:738e:b903 with SMTP id ffacd0b85a97d-4e3738ebafbmr63066f8f.0.1796939823789;
        Thu, 10 Dec 2026 13:57:03 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:6d4e:45c9:496d:85fc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290baa3sm990372f8f.46.2026.12.10.13.57.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 13:57:03 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 0/2] nfc: nfcmrvl: fix error handling in nfcmrvl_usb_nci_send()
Date: Fri, 11 Dec 2026 00:56:59 +0300
Message-ID: <20261210215701.55858-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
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

nfcmrvl_usb_nci_send() does not clean up correctly when it fails.
Patch 1 frees the skb on its three error paths. Patch 2 drops
tx_in_flight when usb_submit_urb() fails, so the device can still
autosuspend.

Both issues were found by Sashiko while reviewing an earlier nfcmrvl
patch. Compile tested only, with W=1 and sparse.

This series is independent of these two nfcmrvl patches, and they
apply in any order:
https://lore.kernel.org/netdev/20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com/
https://lore.kernel.org/netdev/20261209213840.37140-1-ahmetbilalyazicioglu@gmail.com/

Bilal Yazıcıoğlu (2):
  nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors
  nfc: nfcmrvl: drop tx_in_flight when URB submission fails

 drivers/nfc/nfcmrvl/usb.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

-- 
2.56.0

