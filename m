Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796459435;
	b=JOWjghCWPUSSJeX9Wf0fFdJeiMOCZhfrbRC3pMwr4Vb0mrJlOsLzLF3mXht4/WMTh6if
	 lfmls+p/tAwAi9T6k4Mo8ibUazV8ZAO/mDaCKEIa2ypVX3lCjyOrZ7gm+kCLFiAr62FWE
	 +F9iVxk9D0qf5oQup4WgRIDGs7lx8BmQghwz37wcjbc/uFdBqQb3baVZteOaiNSrEyVEs
	 A5AyuZherO16hbi/3BASideB1CZmV2QaK099NLiAyxUoVXR/3FQmljlXCA3Is9Ai6zw8Y
	 +XY/57aQ6XYwk4iwt7y2eHoEo9aTaG24h6akYfJUYeg8YOCWvUftgKgMefgQFKCxssw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796459435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Iuq/KruD7Zp3BVxpimI+IV04UMzPyLoZBjAv0v6NE3Q=;
	b=PpnROYt5Esm0eHnPgNWy537zPFVTI5cNzca4CDKVnSVj/BC3HCLS6Rcze5PdRSE4eYyA
	 eeOTXhwCAIbOYJrZsWhiIPbWanus+gEsm4BkXtXp/8G/VgAQ5wxBDJkXErN5I38hwaeb0
	 WaGFahyMFZSaSwYY9GjzZL8oggs73Gyz9DNsH+qtukm31MGp8dvAXm98H73Wuf3eiLz7i
	 +EwG5oQz7nbZLGp5LmYTkC+guNkI8Ei5vrGrpdiE+Azu1RQeP9MEngBTGAr+xxEYQVvXo
	 m/RRiF9bVBTUQC975SVYHvoLNeTgXBWu5gbsOTGl3UAEGSETgVRpC16aLfQgJdiI/XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c4wDlwJy;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712B0606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 712B0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c4wDlwJy
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a3c08d6928so2587738c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:30:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796459434; x=1797064234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iuq/KruD7Zp3BVxpimI+IV04UMzPyLoZBjAv0v6NE3Q=;
        b=c4wDlwJy4NQq8XG5B9pWcVGdsy4Y89XtiVrDLEn3aRvXKiH1BJ2bGwM99AgLCqmSEK
         OQOvHCAyJGfAScePtO+yg6YglPks1H3DUJ0r1cG4jbEjIipU0IS/3uDPErq/ZHC9HGA+
         xFeFoQr60fDu1lGGZa1Ql7MaHDzwcjCTg7ZmnQDIQK1eY/fNNFEl8jucPWiEtS7ng/5q
         F4aYxKgNEPOIt7SgiTRAZg6UGel5WF9YotQzwrzouhyJK/UIxok/yQYXlIvesiIe7tOa
         QQV+LmSwRJVMg9fap5iE2Dc4HQKF9ZMIHkzPhwwHUwpfCTUPcocGBLsD8Quq8ar7jY9W
         0SgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796459434; x=1797064234;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iuq/KruD7Zp3BVxpimI+IV04UMzPyLoZBjAv0v6NE3Q=;
        b=uI04j9bwq4cjamSXadlzBFRydBExzjxZ2uXG7YxWpgHkP2mXZpn2pypHi9vagDYe9v
         UESoQZKcdFzwGMDnvd3MGVDUrSayxFtSwf2fBnKxxNJWY/osQzwMvu7BGj03TYdU1abh
         wj9YLUPIWGwUIZaXpXOx/etCFU+2CdxDWMG3nAEtQQNe1wutX3oAU2JCjjaldQ7SHnxC
         l8x+DfIx75DSUO0mBrGTe+RGzrAsLNdVBqNpfTGmIHl9Nkv19jX3NSC4pZm/TCL48v/Y
         k4rhGvOXdvhdhEBnuebPxPMrMkG2IkV/dFDkcV3K05IJS5m9QStI3r6LLaJ81ZWc9Nyd
         27Mg==
X-Forwarded-Encrypted: i=1; AL+hErG4Y8AUCrN6qFhZxYGG6uYOpXeRWG4clZO4T765dZfy6ZwMpBUxZwHDl09iCGAwHabhBkVtKraNkeCfO1k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8agY1ws4pZIl/wwg7sy2ZtIR2I51/LOnJi/QXPAGzY8ukFLybs
	irKLyhABGudXkTotrvn5UymvheheeBXY/JsmyYU5d0bbQosQ+gmPkYud
X-Gm-Gg: AZFdTZcIros31imc/hlxngp6mMywFq/gI2wzQb24zntXX9tdUtLsp7waIo6FlyROknz
	q7mvGPBm853y2A2Owm3RRHWGlL+aXiNAxHjW8ExivQNL2faUmNzznovjC57ofP4ky3JjxONES5d
	yhw+68vioWFit6n6MCcHRYA6hRp7ow7k3v+QdYmW1rqxI2xPZIvApZZs9kBjzRUGZnVX5b2/y4O
	uyaccnXuXF88DoHB+wYWkf2mNEGneXNrh/wnZiXU+P93/0dXp4StMSiXpX/N61vxKjUVieVZosM
	0HnVZ5entdKHlye6gC/j8BK6SDeQFhbn9VGlttKxBAuZLjW2b52oL3Eq2VwbQriAtvek8/TC4c1
	/pjEKKW4+t2a3sLKaGtEcOPDS2vidtWEvCvFsufTU+BHuKYrFbgYmLmgdsVM08sxl4cGdwyHO3s
	l76aP2zSHuWTmzmZ+z6MnliA4ZCERECl6zE8IhvhVAiqy9k/lKazfsjSXr5Yw87CGjTFcF4AAjR
	tVncckOgVKEnetx1oQ4p/F3rCJzKWlzGDnsl66/wDQwdHMjqTvQK2+dICcXT8pdSQcF4jiVicre
	C8oNK1fuGa7OECioY1YJlmRNqjXDInYDHsf+gVLNdqoItAtX0Jta1WLeUP90jn8bxtrXt1Y+Rja
	4dgouQLEuTipK
X-Received: by 2002:a05:7023:e4b:10b0:1b5:5a81:d388 with SMTP id a92af1059eb24-1b5d706415amr3921733c88.4.1796459434394;
        Sat, 05 Dec 2026 00:30:34 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm14499280eec.16.2026.12.05.00.30.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:30:33 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: [PATCH v2] powerpc/pseries/hvconsole: Do not read past count in hvc_put_chars()
Date: Sat,  5 Dec 2026 00:30:25 -0800
Message-Id: <20261205083025.2602522-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

hvc_put_chars() always loads two unsigned long words from the buffer, 16
bytes in total, whatever count its caller passes. Commit 934bda59f286d
("powerpc/pseries/hvconsole: Fix stack overread via udbg") documented
that the buffer must be at least 16 bytes and gave udbg_hvc_putc() a
bounce buffer. Other callers still pass smaller stack objects:

- drivers/tty/hvc/hvsi.c sends a 6 byte struct hvsi_query from
  hvsi_query(), a 12 byte struct hvsi_query_response from
  hvsi_version_respond() and a 14 byte struct hvsi_control from
  hvsi_set_mctrl() and hvsi_close_protocol().
- drivers/tty/hvc/hvsi_lib.c sends the same three packet types through
  hvsi_send_packet(). hvc_vio.c passes hvc_put_chars() as its put_chars.
- hvc_poll_put_char() sends a single char through hvterm_raw_put_chars().

Each of these reads up to 15 bytes past the end of the stack object and
passes them to the hypervisor in the H_PUT_TERM_CHAR registers. The HVSI
version query and response happen on every HVSI handshake.

Copy count bytes into a zeroed local buffer and pass that instead. This
fixes every caller at once. Drop the 16 byte requirement from the
comments on hvc_put_chars() and hvterm_raw_put_chars().

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    Changes in v2:
    - v1 was "tty: hvsi: fix stack overread in hvsi_version_respond()". It
      copied one packet into a 16 byte buffer. Sashiko pointed out the other
      callers that pass short buffers. This version fixes hvc_put_chars()
      itself, so it is a powerpc patch with a new subject.
    
    v1: https://lore.kernel.org/all/20261205063536.2519566-2-praneethb2002@gmail.com/
    
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. v1 was drafted with GLM-5.3 and checked with Claude
    Opus 5.5. This version was written with Claude Opus 5.5 after it checked
    the Sashiko review of v1 against the source. I reviewed the patch and
    take responsibility for it.
    
    Testing: builds without new warnings with W=1 (powerpc pseries_defconfig
    with HVC_OLD_HVSI=y), clang 23. checkpatch.pl is clean. Not
    runtime-tested, and there is no reproducer. I do not have this hardware.

 arch/powerpc/platforms/pseries/hvconsole.c | 8 ++++++--
 drivers/tty/hvc/hvc_vio.c                  | 4 +---
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/hvconsole.c b/arch/powerpc/platforms/pseries/hvconsole.c
index 8803c947998e..3190cb7f9a16 100644
--- a/arch/powerpc/platforms/pseries/hvconsole.c
+++ b/arch/powerpc/platforms/pseries/hvconsole.c
@@ -13,6 +13,7 @@
 #include <linux/kernel.h>
 #include <linux/export.h>
 #include <linux/errno.h>
+#include <linux/string.h>
 #include <asm/hvcall.h>
 #include <asm/hvconsole.h>
 #include <asm/plpar_wrappers.h>
@@ -49,12 +50,12 @@ EXPORT_SYMBOL(hvc_get_chars);
  * @vtermno: The vtermno or unit_address of the adapter from which the data
  *	originated.
  * @buf: The character buffer that contains the character data to send to
- *	firmware. Must be at least 16 bytes, even if count is less than 16.
+ *	firmware.
  * @count: Send this number of characters.
  */
 ssize_t hvc_put_chars(uint32_t vtermno, const u8 *buf, size_t count)
 {
-	unsigned long *lbuf = (unsigned long *) buf;
+	unsigned long lbuf[2] = { 0 };
 	long ret;
 
 
@@ -62,6 +63,9 @@ ssize_t hvc_put_chars(uint32_t vtermno, const u8 *buf, size_t count)
 	if (count > MAX_VIO_PUT_CHARS)
 		count = MAX_VIO_PUT_CHARS;
 
+	/* The hcall takes 16 bytes in two registers; do not read past count. */
+	memcpy(lbuf, buf, count);
+
 	ret = plpar_hcall_norets(H_PUT_TERM_CHAR, vtermno, count,
 				 cpu_to_be64(lbuf[0]),
 				 cpu_to_be64(lbuf[1]));
diff --git a/drivers/tty/hvc/hvc_vio.c b/drivers/tty/hvc/hvc_vio.c
index 14c6a5564617..f385978baa9e 100644
--- a/drivers/tty/hvc/hvc_vio.c
+++ b/drivers/tty/hvc/hvc_vio.c
@@ -110,9 +110,7 @@ static ssize_t hvterm_raw_get_chars(uint32_t vtermno, u8 *buf, size_t count)
 /**
  * hvterm_raw_put_chars: send characters to firmware for given vterm adapter
  * @vtermno: The virtual terminal number.
- * @buf: The characters to send. Because of the underlying hypercall in
- *       hvc_put_chars(), this buffer must be at least 16 bytes long, even if
- *       you are sending fewer chars.
+ * @buf: The characters to send.
  * @count: number of chars to send.
  */
 static ssize_t hvterm_raw_put_chars(uint32_t vtermno, const u8 *buf,

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1

