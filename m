Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349717;
	b=OWyDgdJLqMG9oCoGnO16fbk2EJtU40qASTZiafv4T/VIrUzR+puWwvL0a311Z1ajbktx
	 5OSYmofbuIxukeJjmbYa2wTCwXfxihx+S9A76CbpB2SrL/+Cw3RrvdP95MagWG9FUCDsA
	 23Oo0/bIooa3oPrwnJ1IF26tfCFmZw3lWuuISPmkWqtW2sImWNAuV/mlw8vUZXpxjyT6L
	 WpIhu0mK88y/PT5b4NPWnp+njGcqVNTSDXLCZhos2cO4opTaBWAGEL94ztBp4RKPWFcK0
	 6I5yFSizSSL3OJOSXsuQDCpjun+H5p45PiMiCbKh6KSlw/HN4Jqgy5QCqs/idq/7XEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zyaKW+XPFU0d6MIyrN7VOYLebB/Gg+hlTW0wON1P1ss=;
	b=EW798Su5kpOb5xBIxXJk/3cSRI9hJdd4sgBiviAR3eVXB+7BA5xKL+yVHSZhow4ZW610
	 NVSvY2OOKPhWIPQdOHrpe7pQlHiNhbJ1WK8ITROYO5XEzrfrcq/TjIW3t81Lb+rYaSHcb
	 sSHcJvepYcMhWUVF2geMc2kgVkBwDmf+7d7fpkschsSeShN+kZfbYzoYfgScHYjA/xuVB
	 JxKSjd0LLWvBUoyy8ehncz96dTN5WM11PkZWgj5aUAoMogZoM1jWfEhmsn0dwxnbbGXuc
	 GQSK/w1sHPa1P/r89NOfukCIcN+tRR1b76OZrS2UwbtRFnS4WzyED/TXNrNAJnmq80Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FyHbi+0h;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54476606A336
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54476606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FyHbi+0h
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso503587f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349716; x=1797954516; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zyaKW+XPFU0d6MIyrN7VOYLebB/Gg+hlTW0wON1P1ss=;
        b=FyHbi+0hFMf65pdQOk7taU9ZBnfAri+is+j5nGqD4HrO4oKRBY/X6+ytegYZbQWMV5
         oksBM3tNWha5qSoWJKLequBRNCPfQOubCfWQq3t6KseftMyZ/A1NTheKkysQFzORly35
         VXQ5F+nvNBxMHFAlUqYl5i3C1xVw9S4zp7t2NFBay/QfGtWN/V9g39TxeqFX1xOnDV58
         prxFwtoC1JVpNE6o63P8Gt6WZhZ6C0li4KeGqAoxvML+bdjfOWAORePzyGVbGAw0JSLR
         jTCbx4wK9b9w7LcHbx3vlbNNN9M857hlRNM8LOkx0RWmL7Ro4TC1+V7yQU2xiQSCOoNi
         dw5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349716; x=1797954516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zyaKW+XPFU0d6MIyrN7VOYLebB/Gg+hlTW0wON1P1ss=;
        b=me4oN4Ff3625B3XWmOREiO+dQFil+QDNVdyoDWgch5pc/tJKLpq9wOLxtjW06gamqF
         hxz4zeBIyNF1EewB6Tr6D5MQK1BMEJ3lPOu2ryCy05O9WVddUknltf7b4wciQemWXDvc
         hrZalTlkzpf51IPaF0mRptJp+r0oGFqde/i/gP/3aSrMHt8sVnAA/OQh8G4aQGmNHJ64
         0a+9oGAZvBAqb8qpug9K1kpwJ2WVMjjiM172d7BadQw+RslS4Vk7wOgHg74lZb/mXROI
         qSRUtMUf1SMO2/b71DlKe2MnXRXzdgoLAX8N5gEvH2VK/lGS3qVY1ZX1h7k4F03pG/19
         jl5g==
X-Forwarded-Encrypted: i=1; AL+hErEf07NB9YpbPVMGpU6jmatoq7zTp5Dwjg8F3sMmWyQCtBi1l+m8JDEVUiIctbXerg4mCvlLcwLx+D5bHRA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDlV3UquKfzocd25qfiJcpZ95bjoV4xRoMbW242GxJ4l3baLZV
	UeIP+llkIzLmSb4f6wS2xPiS770HPdgFVQfidMfDU5c2RHD/f7IMEE1a
X-Gm-Gg: AZFdTZf+f03MYvWMIm6z7CNNnEu70srNDqueDzx43syVeiOZmHvh0iPzlwhjPPXcAMp
	7oiIvi9t9Q2ye8bTiwhs+r0RVSpKoQE6KC3fFdAz8+HgeQcB3wfkymjqqZseB5qN9r6aR/0SuYV
	rQ+MMyRi7Ner/UJrIOk5/PN48x/qtV1U1E4BOZCxlMWX9zWi/4U+Dal+GSG/w6QY1zVfO49Ep2s
	k94ciPnA9XmzQlFutNyLyKcCogF774PviVVh3BmHgHF6CXtLGVWZBL/haf3NG/Rsv2Fldn51Ong
	kanVT1AjDemFAFxfmTftN57RmvhBTVPB4bS89WiVF6y+8IfPiAIBtLIuuLIZt3VhyX8rpANPmII
	xbdA51tWm/LLO4CdTQGCiMBf/ZpZlIkWpIzdFlDHUr9M3J8MKJ7VxPjpVfKBVdS92rxR67JpB/h
	BD+2s5zSRcyafh+/c5uGaiGRP/cmbS7u+QnAwc0LMUwgXzOma/4JYay+XPzMZGVto1bL/Ubk+bG
	vXcajI7e7lwXDEijZZE3nTTRbcjFtC0fRWxNFv5o+nwG+UnwGvbkdSL3dO+LJThCdJ/HOl74mwO
	dbFp39wiWWfvv61w6SVSzWSj5lRnwa6lk7U=
X-Received: by 2002:a05:6000:5c7:b0:4a5:a777:b5d5 with SMTP id ffacd0b85a97d-4e925da2638mr4658721f8f.55.1797349715581;
        Tue, 15 Dec 2026 07:48:35 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:ba1e:b248:c516:8ce1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95802edbbsm4649952f8f.0.2026.12.15.07.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:48:35 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Jia Jia <physicalmtea@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Cc: Amit Shah <amit@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rusty Russell <rusty@rustcorp.com.au>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] virtio: console: fix use-after-free after failed restore
Date: Tue, 15 Dec 2026 16:48:21 +0100
Message-ID: <20261215154826.940299-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214162436-mutt-send-email-mst@kernel.org>
References: <20260416233753.134082-1-physicalmtea@gmail.com>
 <20261209094722-mutt-send-email-mst@kernel.org>
 <20261214203840.863456-1-stjepan.poljak@gmail.com>
 <20261214162436-mutt-send-email-mst@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 04:25:31PM -0500, Michael S. Tsirkin wrote:=0D
> And can you confirm the patch fixes all the cases you saw?=0D
=0D
Confirmed. I built a KASAN reproducer for each of the three failure=0D
paths discussed in this thread and I ran them against an unpatched=0D
kernel, v1 and v2:=0D
=0D
  reproducer               unpatched                       v1     v2=0D
  -----------------------  ------------------------------  -----  -----=0D
  unplug, then splice fd   UAF in port_fops_splice_write   PASS   PASS=0D
  failed restore, then     UAF in port_fops_splice_write   PASS   PASS=0D
   use the fd               and virtqueue_get_buf_ctx=0D
  failed restore, then     UAF in virtqueue_get_buf_ctx,   PASS   PASS=0D
   unbind (fd untouched)    then double-free in remove_vqs=0D
=0D
Here, PASS =3D no KASAN report.=0D
=0D
Setup is x86-64, CONFIG_KASAN=3Dy, CONFIG_REMOTEPROC=3Dy (without it=0D
is_rproc_serial() short-circuits before the deref).=0D
=0D
I haven't reviewed v2 in detail, so I won't weigh in on which approach to=0D
take - just confirming both are clean against the reproducers. Happy to=0D
post the reproducers or review v2 if that's useful.=0D
=0D
Thanks,=0D
Stjepan=0D
