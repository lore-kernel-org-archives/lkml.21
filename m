Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553997;
	b=y50ZwNaFv5k1uFhbVeJ4o8iLztf90ydEb4JlqQTitoJvlJOw4TzbtjH8epRPMyDP1Ztr
	 E9cNwbef9Nl4QpONsQEx6/Wusyo9rQq7DsiwcRJTjQAq2YqxpGhpo9y2iYyD5uYLCPVV4
	 +piCamQ3CoaLbLVgnkg6h8oinikQV8JmyoZcv5TU39y6DlESZmupf86c9ZC9XXyYkUFMn
	 +j11urNE5VaUmM0nt+Kq8n5cC7s4S+H/02CefVj5f0nI6PE5qurgUqg9X4vxlgsxy3SzV
	 VzZxVhRcQT+kVmk8BpxfenEGOBbl8idktAARWgssm2HpTBSr0U8/ZWHfl/PPeo3oXWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3C8vQpv5y7gim1OmQNg6pMjBCymcIvBwElBAU5Z7Qd8=;
	b=lJ39EwRZququ69mTK82CppVgACAKqtPQeNAbm8kUOVLOiOzPbRupmsg2RExoKSNelpw9
	 ofHM68NlOX64/8SjfwDbP1wQQbmpDZoGpBK673yJBMUe1cqiVr0wsVnyYMDWUefm1e9kC
	 5Bk3ufVQVTv4z8aExNxZc/H9yr7DqeGN3sl86sMpLk3ScvGC+dEouELFymt5gs1qmu1ui
	 Z/MsCG/CSnlQ7uQ6BinSXT+ss/a+MhQUfvktM1c9iD4g7ZnoX6CNpBvDcnV1okLW8wrca
	 Rj4B2dJq9eY5+gbNNtoS1o9QFsL3uZBnw8NGo9t2tMVRv+BU/WtrQX3+zKF6p5uF7iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJZ4bAw2;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBE2606A687
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BBE2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJZ4bAw2
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so45813245e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:19:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553996; x=1799158796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3C8vQpv5y7gim1OmQNg6pMjBCymcIvBwElBAU5Z7Qd8=;
        b=cJZ4bAw27SGl2d1L4mtaL7Liew2jr6stjcN9HBB5+5nx/Ayg/BZX9+PlRRx4dIznvp
         M1XbQqoQa/e5RDoWGEfQo7ByGUCeNnoziU/lf6pcEZ8YNO/f7p424aNde52b6+d4f5ik
         hu8GQfUZCQA5iPfwdOM6eMEtZNBaka58ntSvZy4w2DdFfRrjVQb3ySfJ9oVb/QT+Lu2q
         Jaj6yqhJcn4wjMck6494APvdsdyUk8vuf9MMffwtR5mz7rFrJeywpRr5XgIT0mr2AHWo
         1N5DA3jvu65yL/5yV3eG12KlsGW2qWeAlheXdssGOxmhxuo19dXrM7JXwS5JQ8WR4I3E
         wVwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553996; x=1799158796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3C8vQpv5y7gim1OmQNg6pMjBCymcIvBwElBAU5Z7Qd8=;
        b=rPagUymCuzcnx3bznWPeo2kcbNNfZk+TPx3rEAVi+jWWuSNox5iyNyx/AHqRz1wiBQ
         jlamWkI0WS4NkkrspJkjsynU3/FkfClrww8KRIeJgPk5akddzdxpAB7Sy/0RHLCOuyxE
         P2WQdLcakkXGmzdnINM8THAEuW+rElG+vuL8qeAIwpGOxA5XFj8TlTytuj8qCrJG8Y3M
         gUNmDyz4+4AqWn6bPYIpmvKvVc5+z4TXxLEQTwGw6LX+6Ms6shy1UWpbBa4hVhWZy2J8
         zicCZwQIe1MXLT6y1oVXpHsV+oTuwIsc7MfUh5rl1AEif69tGX+DTErLccOVIJkBg+ub
         UOrA==
X-Forwarded-Encrypted: i=1; AL+hErG9exnrmQqUk5puQsvP/vPd5sXy5xo8UvYQFQISxRuyAVoFlLRoNvH2Md29JNhVrQxX2/v0XKrr3n0FY+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVdWJH0STGoUue4gWb9DyePUp93hzZxVVeEM79o+lKlLS61b/a
	R2DueTJbQylJsjRHh9TWjCiphMOOcQurGUja+OkluSVrwI7H+Nx0ebyG
X-Gm-Gg: AZFdTZdmO7h1d67yhL2zDn7O1Z21VRRPMb+otaeFGDtzliBH6JlZDSP74o+W8ytce+8
	Y8Sg7MJn4Z1qV4WAN8patYfvacwbbOCVI24jpSGc4PYAqy/Cas9a+X+mhtyD6/h8W3lPqkhGFqX
	5SHniWYlEMRwj4AcBed1dicn57QSWSn8GjYSpsc7h6VBQXYF5+5DsOxBIaiDh5LoOdNHqP8xTUr
	PF8ivYS23yQX33Az5tj9QL+9jb53n/O7t2+ch0tp3ihETOC/CSTvberMO4wlG+gqSsD2aHbl+eE
	XB8ce0Hm1KODjSrmiMB63zrN0RFp7tWTycMQGbmMEFbswDY7mq0lT5N5BJqTOwwOInSAlcsUZZk
	pOOiYSnyyDjAXmLKf33AgT0jfmYSXQ5HKcakf0f3Y0cdU60tS9wNWwCLGyny1Mfn7LiH7Jm7Dxp
	kkP8STNX9z5CHB11OqqwVFYhBMuMuLU3AdI60D1db/s0ZQ3/h0wOyHHa/zppaRtmZDz7MXp4OCV
	0crV7qTF+Bfzvj3hDrFuxUigM0W0Uoe/pKTQDlgt1JaG2WYAFwelWzBEfo21n/T08/hcHWEoIzo
	+Oq+a/TJfP+s0bncoFRDRQm4a0+VEfLVu2lI/aWZQ6jevn2VduA2BJyM4qG/bJ2CUjUiWC3ri4r
	b/eU+UT0z6TthcCmF88T5Ft4GnaHKPGcm0eWIT++gGSWphmXz1HdiOu097czFb4HDLK5Iu8qLnf
	MujcGHB6VbP/H4wsQ1FHYVwQwYdVJ9gj3PMEJ5v/R3zydijaicRAO9rcKgtrs=
X-Received: by 2002:a05:600c:64c8:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdcf85bf2amr340223035e9.1.1798553995957;
        Tue, 29 Dec 2026 06:19:55 -0800 (PST)
Received: from MYL150-3871.blob.core.windows.net (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm953391565e9.2.2026.12.29.06.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:19:55 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Heiko Schocher <hs@denx.de>,
	stable@vger.kernel.org,
	Michael Uray <code@uray.io>
Subject: [PATCH v5 1/2] serial: 8250: add serial8250_type_capabilities()
Date: Tue, 29 Dec 2026 15:19:45 +0100
Message-Id: <20261229141946.941129-2-nithibert@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229141946.941129-1-nithibert@gmail.com>
References: <20261229141946.941129-1-nithibert@gmail.com>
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

serial8250_set_defaults() applies the capabilities of the port type
only when the driver set none. A driver that wants to add a capability
to the defaults before registering the port cannot do it today: setting
any bit drops the defaults, such as UART_CAP_FIFO on a 16550A.

Add a helper that returns the default capabilities of a port type, so
such a driver can start from them. It is used by the next patch to set
UART_CAP_NOTEMT in 8250_of before the port is published.

Cc: stable@vger.kernel.org
Signed-off-by: Nicolas Thibert <nithibert@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  1 +
 drivers/tty/serial/8250/8250_port.c | 17 +++++++++++++++++
 2 files changed, 18 insertions(+)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 21ed9c41b751..283e55b91f2a 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -187,6 +187,7 @@ void serial8250_fifo_wait_for_lsr_thre(struct uart_8250_port *up,
 				       struct nbcon_write_context *wctxt,
 				       unsigned int count);
 void serial8250_wait_for_xmitr(struct uart_8250_port *up, int bits);
+unsigned int serial8250_type_capabilities(unsigned int type);
 
 void serial8250_rpm_get(struct uart_8250_port *p);
 void serial8250_rpm_put(struct uart_8250_port *p);
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 36b2b0a2c05c..685ba9331422 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3272,6 +3272,23 @@ void serial8250_set_defaults(struct uart_8250_port *up)
 }
 EXPORT_SYMBOL_GPL(serial8250_set_defaults);
 
+/**
+ * serial8250_type_capabilities - default capabilities of a port type
+ * @type: port type (PORT_*)
+ *
+ * For drivers that add capabilities to a fixed type port before it is
+ * registered: serial8250_set_defaults() keeps the capabilities set by the
+ * driver and only applies these defaults when none are set.
+ */
+unsigned int serial8250_type_capabilities(unsigned int type)
+{
+	if (type >= ARRAY_SIZE(uart_config))
+		return 0;
+
+	return uart_config[type].flags;
+}
+EXPORT_SYMBOL_GPL(serial8250_type_capabilities);
+
 void serial8250_fifo_wait_for_lsr_thre(struct uart_8250_port *up,
 				       struct nbcon_write_context *wctxt,
 				       unsigned int count)
-- 
2.34.1

