Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892886;
	b=0kmhtlwhlttxhenQHoucl5SbUvtCvIT1hNmrlKZ622D182WmzYJo7eZahNwmt/TERoJD
	 cMDmQoaSBt8Zy2bpkXA84va5PwGBwX+9rwzdGKxwOz9UVI5mg33wzV77zw1IoGXHxSuy5
	 AD5wKfgyyC/UgsK9aAq6mb5A4rIHnPfw3fxnUb7o2EPabDEgXvyl1Mik9yLReonRkbVSG
	 vfemanbmyUb6bvLpYq9JVcea7kpNmBelQxNGvGLhwIpg7k4K0s0xiCcWikzCkLiB23ect
	 s+f20V8pxrzHekBKGot5fZ6x7NF1uwUtQOj3Ngm9X/WC58HxAKEy2ujaqAOQUtbdx6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=3fw5TQ0VnfByHT2zXTqnIwnO11RNAwCUETCrkxrdMFw=;
	b=YJzMzSCpLKqWoxxUu+oOs2Ri8nN/ul5dgL1EL1ZGzrc2nntmgHFq6Lllvs0WoKuq+Afw
	 tYBd1qJeVIBfrDJfwPuDKbeGxQpx3i0ixA4RgbAdCpJ8YS9UUR/ealiA66lp3gc+UBUEX
	 9ZoPWLlZBa/uw0QZtfTPJkWgaUigjZYn5xF9H3S4G7VPoPctX3fv67GwyQudfnxqeynW/
	 kTvZUTzP7LFGtfmintp4qf78tv993DTpfB+6ik6+s8tvLzozL0GsydhLOu6FRw3VZRqAO
	 f9T4J6n/JJYfwdidzRbIdNq4/KPY6cGKv2BwHSJS1Rb/+dvSJgH60hw+DexjDurLwTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTsAvOoM;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58EC60A2600
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B58EC60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTsAvOoM
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86156cf8a7eso532920a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:54:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796892884; x=1797497684; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3fw5TQ0VnfByHT2zXTqnIwnO11RNAwCUETCrkxrdMFw=;
        b=OTsAvOoMvtubiUHskJPeEixaJtIxn+3oPOGZgp5yIARenau0/4Gn3cm1e6xTTjzBdd
         dD4KtEbGANJAO6HhUhgVwesP4+O4Zqr1RsNUGTousGjvdPfOLnpgDljQqMLPuLSwuNDD
         8PpSTfdnnKYJ6HySdZFaNnC6M3gIEwbRJE/GP0EuP7onVDhZgf7ak5cvGtRnc1asa5qy
         HO3k6G/TpGuT+T8LZw+gDm/4A0tcY2PlcV0oWY6pDNJuV5P2Cx+t5KBW50MrRCPQTmMx
         2g0kuIPFLYIhF6Ylou12GxCNRLrSClQe/mD0NxWLhowXWEeJl0Ws268NNvxSVgpJhrXY
         E3FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892884; x=1797497684;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3fw5TQ0VnfByHT2zXTqnIwnO11RNAwCUETCrkxrdMFw=;
        b=2geh2l6yEWiAaB0xMVRjOOL6aGuZ1IDTfGyKVGmpPRer3D8+s+0MRBbmNQ2ZlRQQrl
         ilXT52na2c+/EkT2Q4zSS0LjjDA/KDZmg9LoYjLCuMIYjEtYDTkblaVkYIc/iDepMZ7q
         Vr5ufCfynA/d6RCXKw3mCGPQzNCfQDb9RcgXPWSX3ZEaGXHG5MSZ0pagTlnvNuFNGqt+
         q2oNg70nGgaSLg2S+jet4useCInDOQGEbk9m1qtSHUSxIwd2bRmUhUWEtByCxxIOaq9h
         QaPACsi7R0GcfEZJQ2HnUjM+cXRubxSCkCaWsH494Nr1SkKF/r77LQ4DjhEE5Borh+57
         1ppA==
X-Forwarded-Encrypted: i=1; AL+hErGpiwsN8bfJcEwzG89h9wg1h1z2nRS01nD8ye6WgC9NmVKipALRuWk7IP1SeaSc/hXsxPkF4N3kf2/xYqM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4pHDs7EBFBIDwwvdnzTEx2m20WTkp/gm98IV/dFkNVQP5oxAb
	6zKOgOaY9R8GtZakyndOUXlNJDqDUxEky5J7Bc8lwEaplImsnLwcbXhY
X-Gm-Gg: AZFdTZewp6pdgAXT7HSL4h9FmzfG1gkxYd6t0Ncm9qV6DpILwVR0RuG4wROXhgJ0qA1
	of6dXn6TCCX2VUJ41vBrZOpTgs9x2Q6Eo8yM5ePauyQyPqSGDJ/VZtFdtlggmZyrK3yKhC/4T4I
	1caeT8/hdoI8zp2wyB5Xcb+NH+vpLsciFPelG9AKc69ypa1gZyBaZDgaIh+WwmfUuFST4kWvA3I
	zGLZxqtUm0ZEjVl+G6wKqhCnLEDetDAcoMsbNMGjEfvDbo6a96NDpHEMrDCgJfRTFFH9aBHYvii
	WcYJ8QQGqluum9aCD5WhCPNUYpp9gsnHauCs9a5fQkRMUil74ZXraJNWiAuIDmpFslvGfSPjThE
	gNPFJp61hhGaGVl4NcJsTUdDaKbKCSfcc7zbImGdQxK+z91zu+9ZlGMsQer0OtyEqjMzM+frK7b
	7MBp3FmT/QIdpDiHXRUI9yMEb29O774tY3ZMzUxFmRzsByE7kfwPyKI0A+x1G/mAX7reTdd2ZBt
	WVeHNs7EuMXYL4L7Wh66KhBN9+ea3XL4DwVWilLjGiGNdpWW0NX1ld7Bp3EEGccsTI/2rIAY7yn
	q2Ofy8OZz7XZAB0qvdQNESiGs3roATvg//vOfic/BcsvkAFUfuFfYPNAjRzpoddwnYzE+kHcIYX
	GLElMoNo+otbgt7R1+Lwg4IgJe84ydB0h0e+y38sJkyhgdmXeIEB6R1mLtwO+cNrEmA9dG8SKbX
	wkTCb1bspZHDXl6+J+XGR5uiBI/KTgR3lsDiOi+QSYPbUq6MaQeKaXC0bpDiwj/fTpuldZe4aZw
	F8=
X-Received: by 2002:a05:6808:c3f2:b0:546:306d:45eb with SMTP id 5614622812f47-57fab025884mr1363313b6e.35.1796892884585;
        Thu, 10 Dec 2026 00:54:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f960542desm3705066b6e.9.2026.12.10.00.54.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:54:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 01:54:39 -0700
Subject: [PATCH v3] serial: 8250: clear RX trigger callbacks when removing
 a port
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
Message-Id: <20261210-submit-serial-8250-rxtrig-lifetime-v1-v3-1-967a51d48f23@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WQy27DIBBFf8ViXQzG+Lnqf1RZAB5jGr8K2HIU5
 d8LsZR22UqwuMxwZu69IwfWgENtckcWduPMMgeRvyVIDWLWgE0XNGKUlRllHLtNTsbj+E2MuGY
 Fxfbw1mg8mh68mQDvGea9aDhltBJQoMBaLfTmeM75uJw6gD5B+QiPHVI4wNKKWQ3xyfsbCRfPc
 PhYHozzi70999yziPnvSuFkuMozWdVdQWnevetJmDFVy4TiSjv7oTL6ZyoL1LpkJe/LXEEvflM
 fp1MLX1sI1p/2T6ehHuhtQnvF8q7umk7WkGeMN1VRiKopeMHLiuYCGJN1RV8ReQvQJoP3q2sJ0
 canV7AzjOliNVk3SZyayGjm7SBnIfYQbUFfh5hoGmTySvbyeHwDLyufUgMCAAA=
X-Change-ID: 20261024-submit-serial-8250-rxtrig-lifetime-v1-4fa940207ae5
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>
Cc: =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

serial8250_unregister_port() removes the device supplied by a driver and
normally re-registers the persistent slot as an unknown legacy port. The
slot retains its RX trigger callbacks and sysfs attribute group, so the
replacement rx_trig_bytes attribute can still call the removed driver's
code. Reading or writing this attribute does not require opening the
port. Unloading the driver therefore leaves sysfs able to call into freed
module text.

Clear both callbacks after uart_remove_one_port() has drained the old
sysfs users and before registering the fallback port. Its RX trigger
attribute then uses the generic handlers, which reject a port without
FIFO capabilities.

Also copy the callbacks unconditionally during registration. A replacement
port without custom handlers must use the generic implementation instead
of inheriting callbacks from the previous owner of the slot.

Fixes: 8a6c543cf8b3 ("serial: 8250: allow UART drivers to override rx_trig_bytes handling")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v3:
- Rebase on tty-next after c7f84eab214a, keeping its GPIO cleanup
  before clearing the RX trigger callbacks.
- Link to v2: https://patch.msgid.link/20261204-submit-serial-8250-rxtrig-lifetime-v1-v2-1-86264f63cefa@gmail.com

Changes in v2:
- Rebase on current tty-next for resubmission.
- Explain why access through sysfs does not require an open port.
- Link to v1: https://patch.msgid.link/20261024-submit-serial-8250-rxtrig-lifetime-v1-v1-1-731b78d5003d@gmail.com
---
 drivers/tty/serial/8250/8250_core.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index f79306d2f558..08d3d6b04643 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -823,10 +823,8 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 		uart->port.get_divisor = up->port.get_divisor;
 	if (up->port.set_divisor)
 		uart->port.set_divisor = up->port.set_divisor;
-	if (up->port.get_rxtrig)
-		uart->port.get_rxtrig = up->port.get_rxtrig;
-	if (up->port.set_rxtrig)
-		uart->port.set_rxtrig = up->port.set_rxtrig;
+	uart->port.get_rxtrig = up->port.get_rxtrig;
+	uart->port.set_rxtrig = up->port.set_rxtrig;
 	if (up->port.startup)
 		uart->port.startup = up->port.startup;
 	if (up->port.shutdown)
@@ -948,6 +946,9 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 
 	uart_remove_one_port(&serial8250_reg, &uart->port);
 	uart->gpios = NULL;
+	/* The fallback port must use the generic RX trigger handlers. */
+	uart->port.get_rxtrig = NULL;
+	uart->port.set_rxtrig = NULL;
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
 		uart->port.type = PORT_UNKNOWN;

---
base-commit: 0fc23d8d9db8e31249755a7954546703ae22b870
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261024-submit-serial-8250-rxtrig-lifetime-v1-4fa940207ae5

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

