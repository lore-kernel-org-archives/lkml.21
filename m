Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894634;
	b=s9myz8u+VUzn5XZV008u5SvnnkjUruDXg6VJZBe/KgwBy8lCAzSVm5NIlB+tjvvWCrXT
	 DUTcPJgnpOu5PdxbOqV9MVDn4n0ke9l2ekpyccUn7pSniEiCkz6gIBHI0gdM2oAql9yCZ
	 zYBx3XT9g/XopUFlKu0/A/+RaiVVwwIctTzOakKfNinEjwpVrkXoflM23SAgaLhi/a6nx
	 +38yDOHKEMXzdg2doL0TrmzEegziXIDd4r83zxIukNFzoN0pRqoeU4ZltXbDOp4X3GO5B
	 mp5HoZ7YCi4kSBuIzYEqfO4ipIJoINCHyntLFji2KFeuDmRSWRlr3WVcoyo++tE4c0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=;
	b=TjmjZsfeHh9G7wWxH1HDnThiqpNuWbmtGcc7pGVucxSDdzj8KKKXV+STw0wYKT0+wMPd
	 Sxfq4v91W58ER4GMNepBdOBqkDbxcuc7iB7CPIOXBLlpdgTnMsRNuqGPSGp8sEklYJngv
	 VHF57DrNO30soZlSqPq/ilcMDmgqTZoVG3rsvQEFs0oMSX4cLm6axSPwfaOCVkB1ZYpUR
	 H/yrTSaidMdsNOQQx7Mpt0bxruNCNrm+9Veksay8kioM1QLWYJeVlg5YGs2LBAwiHTCvK
	 dQjmniRm0gDaDaMSWYGzm6xt/IoijeyVNIivFuzOJXSYj34eKteB9ad2kLKPAldiGbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GpHwZQVd;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15292606A688
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15292606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GpHwZQVd
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-843cf077f10so1855331a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894633; x=1797499433; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=;
        b=GpHwZQVdveUyD+86TcRA66+BMKvF9M4Kd5HnS8/GAcDZr4/v/VtIWtY7EjJ4EKM6Vd
         YQxRhWBqRPorEQbvnNrofJcJhgnz/j2bG+mRVu3U3qjxFV7PKmxiIaKWVUfPVPBaya/5
         bq6fjx3xYjNNkv1iFHKBtasvgaLMG2KlV0K+Je62411b/nC+3ukbTYhAM/TuG83MxK+o
         5r6EDH6TuIkqtQw3vNlCU691Qkye4c/0vQCWOf/Brqp8xYPr8ls19ht0xZfJDueisVt3
         vZdy5o+YLO6+PtksGHhJnhOjPsY6sLlCEEtv1iHrTjj2wQIEJQKwmji82u60IZQoYalz
         K1mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894633; x=1797499433;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=;
        b=tkdVkfQjKNKspUh8E2xwzyCwlztA99iJFZSaUeq2liTVvz/HCDMWB+2b7SBCPOmwfs
         AeVCiRdjEwA2+CsoKm0ufN4jlSufy8+oZYX9epa1i6pOVhPxXi/1VbazSzYvqtiLLtXM
         nwiY87OLT3sYH5hhryov+Q/0kUfk8MSLivo95zG1nGfsKGo8W7iK9zSshcL4ZKrOdKJr
         Z0IHU4eJt0CGmm+6WePjYY72nmMY61mLUfgsn21oetI1hpuRrSYeVHkGFiEQNawq3/jH
         pDtRZFJqNlGX/UVlbHhcNJSKgwjbcRZuyIQ1aI36+/dfmDbD8EGepAV71MJioyh2Jv+a
         NBjA==
X-Gm-Message-State: APuU4Z9WtbfZysM7prQVkFKdLTdK2L8/5E8vpHXVQui1jsTHca64vhdJ
	mPg0sjtHlAV41YOTV0WNigjR3/xaunH/UMozdbOLTC4I6Sy/bXYGnPV+
X-Gm-Gg: AZFdTZenW3HYWIE36Gbv4QBQIOrChylGTcMfwscldwyflvKHd87QtVEhmSqtQiWa4ZA
	4I4IUmdQMO8IZT22cIb5iIq5b3s3BeSr+uERvFElAm2yszrpNktmYwUeRvN39fkNBBbuiPLR3sv
	PuKFMIKm/+Yc9eIvuMUEvbsS5WKUudU+M6cm+txAG7VivUzrrJ0ULdLgz0PH7sJCLCtrSO1sd5H
	kq+oCKAC6ogjDUHA4qT9Mh87Sqx3SnuCcuXA48ebFf35/oTdrdyMToKtOoU9VmDeE/snUnHoHf2
	AAtQ5iRyBPTllj8GOaWhY90Nz1taBergPULnuvGo8iWgzjWiL1glvtd/5M/5WXpmPoZ0SL9Yq53
	ARRDY2YM2EeGE2PxRXECkiwEi23MhrnIEaH74KsMuoA177EfVx27mN9YUmNnOYElwfmME3gyzox
	bzm+wKSj8S+SMLJzA15ObsEwiKfrY97ESyYPHNynGo8Dgk13GNLbnAQ95r0Py+pMOU25BkKLFGx
	ZxiJlKYtahrVsXGPN+h5y8sxGl8dPBp8bCjbVg4TuIMEPHk8m/KrB1HT2Tq3/TXyAMs3O44cnjL
	+pDU+xI2USy/bzrNP4Y0CmSbw6SI0y6XU6V6LuV0unxU3ZijitP9NYwWUx3AImJGr+9JShH/jsu
	f6I3fwV1yOCtR5eosD8I56O/TQMF0j3fMvHFu7W2eDUxgZbnu5Yvho0uBhsWtpWn2Jz/kb26tTa
	gVjb/2UUMPccXeaqI1BhbIjyNhHalinmse3+6B569SE1CbUFs05gN1ngUK+MZ4UFNVyNQ9pqG85
	Ww=
X-Received: by 2002:a05:6830:34a9:b0:862:cae6:db3d with SMTP id 46e09a7af769-8643c3f137bmr4930431a34.11.1796894633055;
        Thu, 10 Dec 2026 01:23:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:02 -0700
Subject: [PATCH v11 03/11] serial: 8250: widen RX trigger byte counts to 16
 bits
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-3-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

DesignWare UARTs can have 2048-byte FIFOs, with receive thresholds as
large as 2046 bytes. The byte-sized threshold tables, setter argument and
sysfs parser cannot represent these values.

Use u16 for the threshold tables and byte counts throughout the 8250
conversion and sysfs paths, including the uart_port callback interface.
Keep the FCR encoding byte-sized and preserve the existing threshold
selection. TIOCSSERIAL can change the configured FIFO size, so check
the Moxa trigger against both that size and its physical 128-byte FIFO
before writing the byte-wide register or updating its cached value.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h        |  2 +-
 drivers/tty/serial/8250/8250_mxpcie.c |  5 +++--
 drivers/tty/serial/8250/8250_port.c   | 12 ++++++------
 include/linux/serial_core.h           |  2 +-
 4 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 6225027ed7b4..1f4f66321d41 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -69,7 +69,7 @@ struct serial8250_config {
 	unsigned short	fifo_size;
 	unsigned short	tx_loadsz;
 	unsigned char	fcr;
-	unsigned char	rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
+	u16		rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
 	unsigned int	flags;
 };
 
diff --git a/drivers/tty/serial/8250/8250_mxpcie.c b/drivers/tty/serial/8250/8250_mxpcie.c
index 0a3fb63991c1..3b2c3e7b034e 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -48,6 +48,7 @@
 /* UART */
 #define MOXA_PUART_BASE_BAUD		921600
 #define MOXA_PUART_OFFSET		0x200
+#define MOXA_PUART_FIFO_SIZE		128
 #define MOXA_PUART_TX_TRIG_DEFAULT	0
 #define MOXA_PUART_RX_TRIG_DEFAULT	96
 #define MOXA_PUART_RX_FLOW_LOW_DEFAULT	16
@@ -257,11 +258,11 @@ static int mxpcie8250_get_rxtrig(struct uart_port *port)
 	return serial_port_in(port, MOXA_PUART_RTL);
 }
 
-static int mxpcie8250_set_rxtrig(struct uart_port *port, unsigned char bytes)
+static int mxpcie8250_set_rxtrig(struct uart_port *port, u16 bytes)
 {
 	struct mxpcie8250 *priv = dev_get_drvdata(port->dev);
 
-	if (bytes > port->fifosize)
+	if (bytes > MOXA_PUART_FIFO_SIZE || bytes > port->fifosize)
 		return -EINVAL;
 
 	serial_port_out(port, MOXA_PUART_RTL, bytes);
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..31d15e52a7a6 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2977,14 +2977,14 @@ static int serial8250_request_port(struct uart_port *port)
 static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
-	unsigned char bytes;
+	u16 bytes;
 
 	bytes = conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(up->fcr)];
 
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, unsigned char bytes)
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
@@ -3042,7 +3042,7 @@ static ssize_t rx_trig_bytes_show(struct device *dev,
 	return sysfs_emit(buf, "%d\n", rxtrig_bytes);
 }
 
-static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
@@ -3063,7 +3063,7 @@ static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
 	return 0;
 }
 
-static int do_serial8250_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_serial8250_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	int ret;
 
@@ -3080,13 +3080,13 @@ static ssize_t rx_trig_bytes_store(struct device *dev,
 	struct tty_port *port = dev_get_drvdata(dev);
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
-	unsigned char bytes;
+	u16 bytes;
 	int ret;
 
 	if (!count)
 		return -EINVAL;
 
-	ret = kstrtou8(buf, 10, &bytes);
+	ret = kstrtou16(buf, 10, &bytes);
 	if (ret < 0)
 		return ret;
 
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index ca8d009e5c36..e2cebb9e9bfa 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -460,7 +460,7 @@ struct uart_port {
 					       unsigned int quot,
 					       unsigned int quot_frac);
 	int			(*get_rxtrig)(struct uart_port *port);
-	int			(*set_rxtrig)(struct uart_port *port, unsigned char bytes);
+	int			(*set_rxtrig)(struct uart_port *port, u16 bytes);
 	int			(*startup)(struct uart_port *port);
 	void			(*shutdown)(struct uart_port *port);
 	void			(*throttle)(struct uart_port *port);

-- 
2.53.0

