Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377525;
	b=ZMdqjBd4vcxfcwuA/5Q3tcsv8pXaDxS6aT5g0z6+f1PbmQSi6JD2d7aOl2rP+luPWxYj
	 0mIIVQH8I3kbRtnpZWHRk5b6MNrHHo9QNujG0BMB4BBEYhYeq8y6Rgp377A6AWIujM7NA
	 QNb1qyjcxKcPwgnarta+hv6FmY223Ewty8NBIFCFwgGykjZxSHnB1J/VpYkERn8l10AKM
	 1Gq2gaeIUDybdl3YcwHr/HWgPE8sopprm8nC2i7uvGt8wuyRnuSyVG5qAjvWjjfb1FIzz
	 7m2SCQ75XbVFfrR9q5qjvB82t25D7OKqphC85U+w5Bdf/vXUM+p6QfNYuDMAnag7mnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=bvpDNAz0xzml6T/ZzNdXw3vNCQAxj9oLSslhWBbnorU=;
	b=sSDCyfI2TzBvvDza78kU6zDpfJDL3aZ0J39L22T05MASM0r0Rlk/cKb1V5NCpGIPzQVN
	 nDIH5Mk016H/vPA2d33mgF0SA0oEbXZN6jFMvuLs3SXZUX+wX69fJola3gaP5JnpUZ0qw
	 990upkQ/JQsw9a2Hx4EBNp13milxwCT6c0hp88smSy50YeI96nuMz9l8ixaRf+VZgWToq
	 zczBIH5lFib+Bn5t715/MRFIB0e59fgmdS7Wg1wG/hlJs2wfSrdmVSJmxN2KVtEO4K8QJ
	 5pvtFGmroIp/wWVCpuqZwk08+MroFQ9osrfE72xKXr8riG7AggpAjQu/V4uFtgUjvTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P7eh1Kgr;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CAB606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03CAB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P7eh1Kgr
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-6ddef424972so564810eaf.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796377524; x=1796982324; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bvpDNAz0xzml6T/ZzNdXw3vNCQAxj9oLSslhWBbnorU=;
        b=P7eh1Kgrgn8e5QhdD8C4wGbzgBWmWSOkv1Qao+JPvPbhD06LEp5xg6YLtmyiThaoJV
         0HpCV94iKgIbzIm2rZly3l7+R8id+92Wcl+EcsTSMUeVxiNTwsnoOw52lISAOIv63AOB
         J94aFN3yzSXkw+DwFHitS88JF2KSx26756dWfXe7NYM9h5HI61rwwDKOGmGLDnOqZvKb
         L6zMHz6eUwtneQT4m98ap16qv+tT6QZW4jID98GAAdtkGOfyGyGI+OKEbLlE7pNrpoxP
         CEmoB8n5hC7AZ2c5Ym2omD5+bBvJFK9kppX4Riscq96DB6JDZcCGc/Ol2hsr6cm0hvB4
         /YLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377524; x=1796982324;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bvpDNAz0xzml6T/ZzNdXw3vNCQAxj9oLSslhWBbnorU=;
        b=xyurye9MkhvQphkqxhSRbnNTE/PLFwOtmmWQsY3rIBiiwd46sOj3kVkPW+0lYuRJmJ
         ebz6/ON4h0JW1jHMtvJW1T55+P/OQ/8Gt0KNn706Ksv/lSwEnpkSYjWt9WWBPLXsthJC
         2U7OzR32H+vCDRpKLeVdcqZyuZYoosQft67Zc6TqgUe2qDm6gpDfhGbr9iuRYd2bH3XE
         hF3uKyiJem8XVD0Ng84den0h4xKn2Xm1NSZ2p4WIKQQ+AUCc++j/OGHBfvwpFR8apT99
         yGKEN1zCqtrXyqguVSps6NuBwdeXlFoPmHXkCCjQwt9ynANp+4YdyKrTdavLoVtStM8X
         Qozg==
X-Forwarded-Encrypted: i=1; AL+hErHpN4q6KfwXPJEtOlhJbed4dOjqw2/8/tEPvdICNt80jpaKZCLReA+mTKk+R/R1PldxJ+Gw/YLZ2952yIo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PHtBCnr0tqxCrzJXzXFgSzmzMdCkvQKGDnZ7ifjpooKqxTJss
	Hyqp7D33AsyWmdDvwIceen9pc9fgdJi3Fveo8Orbzv82Ewscu3f7S2zT
X-Gm-Gg: AZFdTZem5aDRMFtaR97tV0Z2NLXvCQuY2t8ND7gXsvAj4nR9QrqNtRKct8sGaSXkIbP
	IMrmwnfNJiUsd4876XVkKM+ZR7OkihiSnFfUb7tkC+6ShGTr1g4o1UHvSvqsaB/Dha7dq6aKHAa
	3+B9YvpwD1BogoBrJwcDDLdXJ0f+WqG9aAZ7fyuauXPJgLGeDymfFtSInpXkt877WN1js8eOjGD
	2PioQCbMk70Rhvid5NxpFRunpZ40IJWG4EFncdpJIRASCCzm1fFNJCAaB7kB2pvThVDpkDt5drV
	z5MdUr/+ZczM0grQYIfuZZjOddHu7WSUVX+e+PfRAaN18RdJYRBWBGKSInLPfJKCgBTsQ3O7CNi
	LZBH2NiTdEzj4pJFHfzhZ96FZb2/Wub7IQ+WNGA/nqDS8sM2MZ3OtXsjP5cmvq6eWbKLhWMBKxD
	eN74RD+wPnj07vimJOWUo3nqIBP9kaMBAR5yHUpEFYHCEmkLPJuve3Eb1cKqxO4Tcd8xQ9LMGQU
	HyZIHWNfvhIIIpXXy5g8yPXNDQyAjhxdp9DGxgNelQFfgpWU7axRFwFEzMgNeT9P3XSzzTfgXPC
	CqV607VsnXIVXsdB1sVgHWJ+Oh2Wvz0N2nKy2IX0i4dxaUkagPtHqYSsKuBy9B2Jsh23AgHpe1b
	PE2e9CiDDwWKboAqiQgee4Ewm7H+eeW5DmPc9/xIFgI0OX6wc1MDwnNYLe2HRF2CKCXimUPmWJo
	EIeFuxNGBCB/llYFr83j4pzqtWN9JYGI+n/Vs0DsWdhkBfdHlRZ7wH7Q==
X-Received: by 2002:a05:6820:8918:b0:715:21d1:b81 with SMTP id 006d021491bc7-71bf22c8d53mr776643eaf.80.1796377523819;
        Fri, 04 Dec 2026 01:45:23 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm1655630a34.11.2026.12.04.01.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:45:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 02:45:17 -0700
Subject: [PATCH v5] serial: 8250_dw: preserve BUSY-safe fractional divisor
 programming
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
Message-Id: <20261204-submit-serial-8250-dw-divisor-v1-v5-1-722389dea6aa@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XRS27DIBAG4KtYrIsxr9jJqveosgAztmn8SAC7i
 aLcvRBLlZVVKsFiGPgY6b8jD86CR4fsjhws1ttpjIX8yFDdqbEFbE2sESvYjhaMYz/rwQacnqk
 eV0wW2PxgY+PTyeGFYtnQXbUHU0hVocicHTT2+vzi67jW0fiGOiQ33dDKA9ZOjXWXjkK4kbjxC
 NeQ2p31YXK354gLTcw/pomL4kZIZoTWVNPmsx2U7fN6GlCaZmFbULwBsggWnNVKcl5xuX8F+Rb
 cvQHyCJZGG7oXQBtevYJiC5ZvgCKCgpZUqFIClWoLPtYEHFzmmHVYY1kTCA7gkHUhnP2BkNaG/
 ARuhD6fXEvOsya+Hkhvx/lK1ka6Q1oH7alLgeWxzP6COz4ev8OckJZdAgAA
X-Change-ID: 20261023-submit-serial-8250-dw-divisor-v1-5f1689ed05a8
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Raul E Rangel <rrangel@chromium.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

dw8250_probe() installs a divisor setter that makes the UART idle and
checks DLAB before writing DLL and DLH. When dw8250_setup_port() detects
fractional-divisor support, it replaces that setter with the library's
callback. The replacement writes DLF and uses serial8250_do_set_divisor(),
bypassing the divisor setter's idle sequence and DLAB readback.

If the LCR update fails to set DLAB, the subsequent divisor writes can
reach TX and IER instead of DLL and DLH.

Expose the library's fractional-divisor calculation and DLF write as
shared helpers. Install the BUSY-safe setter after hardware discovery and
use the shared DLF helper to program the fractional field only after DLAB
has been confirmed, alongside DLL and DLH. Keep fractional-divisor
detection and calculator selection in the library, preserving the core
calculation for integer-only ports. Let the shared DLF setter check for
fractional-divisor support so callers can use it for either kind of port.

Fixes: a7b9ce39fbe4 ("serial: 8250_dw: Ensure BUSY is deasserted")
Cc: stable@vger.kernel.org
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v5:
- Rebase on current tty-next for resubmission.
- Add Andy's Reviewed-by.
- Link to v4: https://patch.msgid.link/20261027-submit-serial-8250-dw-divisor-v1-v4-1-41714a75e15a@gmail.com

Changes in v4:
- Leave fractional-divisor calculator selection in dwlib, removing the
  platform driver's DLF capability check and getter assignment.
- Preserve dwlib's existing getter callback through a static wrapper
  around the shared calculator, as requested by Andy.
- Link to v3: https://patch.msgid.link/20261026-submit-serial-8250-dw-divisor-v1-v3-1-7dbd194e1f38@gmail.com

Changes in v3:
- Move the fractional-divisor support check into the shared DLF setter,
  allowing the BUSY-safe platform setter to call it directly, as requested
  by Ilpo.
- Rebase onto current tty-next.
- Link to v2: https://lore.kernel.org/r/20261024-submit-serial-8250-dw-divisor-v1-v2-1-032ca5338359@gmail.com

Changes in v2:
- Share the fractional-divisor calculation and DLF write through exported
  dwlib helpers, and use them in the platform driver as requested by Andy.
- Select the fractional calculator only when DLF is implemented, preserving
  the existing core calculation for integer-only ports.
- Link to v1: https://lore.kernel.org/r/20261023-submit-serial-8250-dw-divisor-v1-v1-1-f452d4bb1b1f@gmail.com

Previously included in the DMA cancellation series v4:
https://lore.kernel.org/r/20261023-submit-serial-8250-dma-cancel-v1-v4-0-e759de1839de@gmail.com

Changes in DMA cancellation v4:
- Keep DesignWare's BUSY-safe divisor setter after fractional-divisor
  discovery, writing DLF and DLL/DLH only after confirming DLAB.
- Link to v3: https://patch.msgid.link/20261023-submit-serial-8250-dma-cancel-v1-v3-0-d78f9e4c4932@gmail.com
---
 drivers/tty/serial/8250/8250_dw.c    |  5 ++++-
 drivers/tty/serial/8250/8250_dwlib.c | 24 +++++++++++++++++++++---
 drivers/tty/serial/8250/8250_dwlib.h |  2 ++
 3 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..e9bb1df45e33 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -201,6 +201,7 @@ static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
 	if (!(serial_port_in(p, UART_LCR) & UART_LCR_DLAB))
 		goto idle_failed;
 
+	dw8250_set_divisor_dlf(p, quot_frac);
 	serial_dl_write(up, quot);
 	serial_port_out(p, UART_LCR, up->lcr);
 
@@ -651,7 +652,6 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	p->set_ldisc	= dw8250_set_ldisc;
 	p->set_termios	= dw8250_set_termios;
-	p->set_divisor	= dw8250_set_divisor;
 
 	data = devm_kzalloc_obj(dev, *data);
 	if (!data)
@@ -768,6 +768,9 @@ static int dw8250_probe(struct platform_device *pdev)
 	if (!data->skip_autocfg)
 		dw8250_setup_port(p);
 
+	/* Use the BUSY-safe sequence for both integer and fractional divisors. */
+	p->set_divisor = dw8250_set_divisor;
+
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {
 		data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 9bb02a4ab11f..91b3607b64e6 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -23,8 +23,8 @@
  * we have: div(F) * (16 * baud) = rem
  * so frac = 2^dlf_size * rem / (16 * baud) = (rem << dlf_size) / (16 * baud)
  */
-static unsigned int dw8250_get_divisor(struct uart_port *p, unsigned int baud,
-				       unsigned int *frac)
+unsigned int dw8250_get_divisor_dlf(struct uart_port *p, unsigned int baud,
+				    unsigned int *frac)
 {
 	unsigned int quot, rem, base_baud = baud * 16;
 	struct dw8250_port_data *d = p->private_data;
@@ -35,11 +35,29 @@ static unsigned int dw8250_get_divisor(struct uart_port *p, unsigned int baud,
 
 	return quot;
 }
+EXPORT_SYMBOL_GPL(dw8250_get_divisor_dlf);
+
+static unsigned int dw8250_get_divisor(struct uart_port *p, unsigned int baud,
+				       unsigned int *frac)
+{
+	return dw8250_get_divisor_dlf(p, baud, frac);
+}
+
+void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac)
+{
+	struct dw8250_port_data *pd = p->private_data;
+
+	if (!pd->dlf_size)
+		return;
+
+	dw8250_writel_ext(p, DW_UART_DLF, quot_frac);
+}
+EXPORT_SYMBOL_GPL(dw8250_set_divisor_dlf);
 
 static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
 			       unsigned int quot, unsigned int quot_frac)
 {
-	dw8250_writel_ext(p, DW_UART_DLF, quot_frac);
+	dw8250_set_divisor_dlf(p, quot_frac);
 	serial8250_do_set_divisor(p, baud, quot);
 }
 
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index 39fcb1b323ad..7191cabfb086 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -97,6 +97,8 @@ struct dw8250_port_data {
 	int		srbr;
 };
 
+unsigned int dw8250_get_divisor_dlf(struct uart_port *p, unsigned int baud, unsigned int *frac);
+void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
 void dw8250_setup_port(struct uart_port *p);
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261023-submit-serial-8250-dw-divisor-v1-5f1689ed05a8

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

