Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797970172;
	b=V1OC18ekyQpbLaFu3VF/Y7l0O48+6AryIuzYzkrQ0KzLSNcdTwcXlG+fMXdvJbJlBhrh
	 /fMFqM267lYQmnjHxSz3PDkNE6Us6gS7NKZ7G+J5K4QEtR+oPWEubAnD/M9lXfOeV42Bs
	 rrnRv4USXYgqYIKojbqkjw2FOmteq9JQXN8lDt4TS4Nd/HbAWKUqCKO0wN+muuXjal82S
	 DykCuFNzI8ZFapE9OwPHtu5fjIqtMzL9c62AwDK1qQcssP/jEZqAfPLZGL0i9fiZUbMmt
	 C1WVxpr85P1mjgC70LWQKtp4jKABDyFj0Ug/zqhmRgPdrZ8F4xT1ewnfSUN73II1cow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Fe4MbNR3/4UuJQLtjQgcWhVIdxv4HyCPo1FtFN5N6H8=;
	b=41uJKtN5TiffcEzGOlD268Va6nk4wOo+IPC7XhPuSKh4kDpK8C0Lrq+BRfhWKKWbAAls
	 ibs/hizlpOh/jEKOlvCT7QWwGYRHwgcVHH35AvzOxcfwaiqvuOpdGWsOCHBz1tF+jJBzv
	 VHaZWZtaetZgZ923mGGntzDR0Nj2tEIPnvCFkRvrEsdlGfhMu6BnR8d9EQSMdzhFc9EQx
	 BoYRD3AWCC2Q7nqEs1TlyHipUHRzGwpjNDFHkr8Fx6mMq1nO//y8VQKgnccu+cFJJmsm5
	 itIGfP1AEgv7Oc2qiSOc8qX8f511gWX7B++b/Mt99iRxWYGrPNEJdzumlHL2TG0ZTgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PQx1YKM7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0FE606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E0FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PQx1YKM7
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71d96a19c28so480781eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:09:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797970171; cv=none;
        d=google.com; s=arc-20260327;
        b=MGDG6w3ajSa+nTely7IFDWfLNWjLxlYhJbGlPPYXeteOtBysUNQK8yTHvZBMO8pRV7
         LrfcKka51BJ6LufRoHUvmjwibpn+Idcmx2BlvXPA1+fDJGjOf5tFRRIwsXEXdHTveswX
         I+TdsfZ1/3trpW/8ZQHUjSJd1Oz0+s1XTHEmW4HnRtRwaE6Cg4KVvZdJ+rmWjBJ0KL9O
         KuGiCjkiAWnz0P1wnJYHXmKUIJVE1DXJcaojJTOsbSCIAJ1yxcIaU8oOEhBQ0hS2kgmB
         O3btMh8TcgzOzJ9U52/BYOyMyOyJrsLAe3VRi7+E4kkcWaNXJsmyUWAUjm376fru9FE/
         N4Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=Fe4MbNR3/4UuJQLtjQgcWhVIdxv4HyCPo1FtFN5N6H8=;
        fh=MtrkoeJDvBFj9wMM8MYnErJc544mmTwuhrixrWghwuM=;
        b=AXjcG3oVK1EwKijkvAXrBq2DGiAvTCKdKvo+51MXFXCCR7DLJuOxFDiX1mKZ7a4pxI
         /Ohsm/aHjyoRf+1j5bnjhWbi7GlqA1bffMCSlU4gVsaRTdh/iJwcg1QGABt65akVtmad
         fVFiFHhoiA6PXUjtalz+KUPtYj+Ff5UABOz8zBPxRDFoLuRVcr+8bqHhJaUM5cKnSXIe
         vfd8vW3BL5trpn884GNBrlNtjQeQ8j4zHXHnu1hRr49OAVxhf47bhrCBvMAuozwSXhU0
         xo9gp2i0X1Sz2SX0O8K3LdZtFviJB1Uiagt8oTb3FkxDfy8RRqR5Z2jNHtp1FbAomw4w
         KFaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970171; x=1798574971; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fe4MbNR3/4UuJQLtjQgcWhVIdxv4HyCPo1FtFN5N6H8=;
        b=PQx1YKM7GxqyXgrGN2y9Uk4Z7X3a0+0aYMGo+UwUq0tPS/CdqcBDX4GjarAgPQcWEO
         9HR8iAHP2g2qDzqZiFOOi/F/FWKmIts0tkv/1biP3TyGflZHn+gS/7ArUKhtYhV1otD/
         HfMp5rpubaAFcxLacQb2Ke1rY4wvcsppPTWxPnfvWsTHHFO9b1dUYLb3gvRx7WtWSEd8
         VjcK9TjrhFMZGlAWb7IXSZMBLJ5BQnJQJSPkHVWlz+C114aoDcoqxxLgqdif1nMwKdOK
         BtHdYoxl/FUHgNmhfIYp9KLhPB6x/3EvgB2OqW5kcxZG6T3ByXlRxL+fpI8Ndal18Ap6
         zOWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970171; x=1798574971;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fe4MbNR3/4UuJQLtjQgcWhVIdxv4HyCPo1FtFN5N6H8=;
        b=faigpww6UmusMCSOaTNa1vdXW1JZBbBgEz4I7fW3DLPHgc+gyh+0ldCiNCvdz6PYP7
         bpi2mYk0ZjAYXBCTuILJl9fQJcD4sVVu5a9RgQTg22iaONpJHS+PE5ypsQ/F0Hbc6FqT
         w+foi+qVPbaOdoNypP+csAnWBGW4eArezqIy5gUjcYZPd1HWffZOM2Gg+Z3FcRqO+LAu
         OglW0uzGjHqCSSztvILq7WJEGun9g60G4RllhrJfdfZVpJOJMg8YhRNT1s8T/OuDQVq8
         53iodKaCFQxQpgbnr47Lbo+xi+ZgFdKqPJxd9GlY4V2xkxW/X/b3ODXXCrvwrOuoVMtK
         j9Bw==
X-Forwarded-Encrypted: i=1; AL+hErFMc7aMsdjf+2wIUX9sG1tgen3m+J41FTAPEAynchC0VsRXg3v8QmdZ3Msdh7QpLhr7VEZy2ykI6xeE5WQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhScC3EuWX0ny3Gf9vR1K2nmbyeq51rd+OcLW5RYioXSfLAWGu
	gaQcpfAyXtYcx5dQSGyUzwntmm92Ou3PKl1+//CAAU6TnsPaeIujT3RWUcxC0hml7sDfIUMN8wX
	at0w2GGrzQEg5O0wRkTp2GdwFfHJ3x2OGjr49
X-Gm-Gg: AZFdTZcPJIgYFZO13iJGwNaO8o4JzIVf/WMJMIbL4B2CKYPp3VmCzo3WczEjC5ER7JR
	B4sA8ZYKZshSkzU/ZxzkWYRS2eHzfPy7QvccjniC0MD+pNsFozJmmepMinXhkM4o1w4cclU3eac
	bjla8pJyL6pyzvsfk2pybI72VoveBEd21VFVo7ekv3arQtykDigBjvrrSjH5mHqnls5G9W0tARh
	eohfpp55IPodE2III+A/TH3cmCVfibm9mumGEqmUmanb6P9U7WRmXDLK4FKX2qF81jQJwkHhar9
	tdpovZXS0MkBO1LwHyXva+n+1VmiNSSVlFrcy/I8bFAkemjg4+WVhB8p+E+qNyQqxcCjGZc6d9T
	qQ58kN5sDDrUSozWlFZbmiw88j+yxXKXJ7jpXradQZqPS6e6zXd0kNVojZqmQsrmcajpL86Rj8B
	8AFxVqF+tizb4Fqhtqac7zY0KMVENhdYt5DB2JRZ3EhU60eLtuehrrv9UK8eEMu0uRjWYlewGZQ
	APu4sK698RrR7zgt3VcjXVG7G2LoppA5o1E2H9Fygsl3GZqS3WaF+odPd/gIeMiziZPPPmsz0s7
	W0KK
X-Received: by 2002:a05:6820:6ae5:b0:71e:17e:50e6 with SMTP id
 006d021491bc7-73ac7e8ffb2mr2183170eaf.74.1797970170913; Tue, 22 Dec 2026
 12:09:30 -0800 (PST)
Received: from 587054872955 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 14:09:30 -0600
From: matti.paksula@gmail.com
In-Reply-To: <aykyiKewe5EaTpsn@black.igk.intel.com>
References: <20261206100349.15-1-matti.paksula@gmail.com> <ax_IN3a8rwffYnWP@black.igk.intel.com>
 <CABE=HBkcYoWQqs_h3emTqEhAQeP0-n=4LrGbptt6BcNoVeBhmg@mail.gmail.com> <aykyiKewe5EaTpsn@black.igk.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 14:09:30 -0600
X-Gm-Features: Aa3M54qbhU0eccHrX3ntRkA-e-v13sUx-7BBW6xS5cNgcaR-9w7lDnj3US5zeZc
Message-ID: <CABE=HBmqpxBD=RbM-HDot6AA7AFASOH_PMYb5vv0SUrDZEn7HQ@mail.gmail.com>
Subject: [PATCH v3] usb: typec: ucsi: Limit ucsi_run_command() return value to
 buffer size
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Matti Paksula <matti.paksula@gmail.com>

On a ThinkPad X1 Carbon Gen 14, the PPM reports 24 bytes in response to
UCSI_GET_PDOS even though ucsi_get_pdos() asks for four PDOs into a
16-byte buffer. Because ->read_message_in() only reads size bytes,
ucsi_run_command() ends up returning a length larger than the data
actually read into the caller's buffer.

ucsi_get_pdos() then counts six PDOs from the first request. If the
second request returns two more, con->num_pdos becomes 8 on the 7-entry
con->src_pdos array and the power supply driver reads past the end:

  UBSAN: array-index-out-of-bounds in drivers/usb/typec/ucsi/psy.c:122:23
  index 7 is out of range for type 'u32 [7]'

ucsi_register_altmodes() trusts the return value the same way over its
2-entry alt array.

Limit the length returned by ucsi_run_command() to size when a buffer
was passed, and log a debug message when the CCI length is larger. Use
dev_dbg() rather than a warning because a longer reply is not always a
firmware bug: UCSI_GET_ERROR_STATUS returns 16 bytes while
ucsi_read_error() intentionally reads only the first 2.

Fixes: 1f4642b72be7 ("usb: typec: ucsi: Retrieve all the PDOs instead
of just the first 4")
Cc: stable@vger.kernel.org
Signed-off-by: Matti Paksula <matti.paksula@gmail.com>
---
Changes in v3:
Rebase on top of Greg's usb-next and resend with 7bit transfer encoding
(v2 was sent as quoted-printable, which soft-wrapped the hunk headers).

Changes in v2:
Use dev_dbg() in ucsi_run_command() when a reply is larger than the
buffer (since UCSI_GET_ERROR_STATUS legitimately returns 16 bytes into a
2-byte buffer), drop the unrelated psy.c check, name ucsi_run_command()
in the subject, and rewrite the commit message more plainly without the
incorrect EPR > 7 claim.

 drivers/usb/typec/ucsi/ucsi.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index ef9b1c9ce7..12c76b2d22 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -130,6 +130,7 @@ static int ucsi_run_command(struct ucsi *ucsi, u64
command, u32 *cci,
 			    void *data, size_t size, void *msg_out,
 			    size_t msg_out_size, bool conn_ack)
 {
+	size_t len;
 	int ret, err;

 	*cci = 0;
@@ -163,7 +164,18 @@ static int ucsi_run_command(struct ucsi *ucsi,
u64 command, u32 *cci,
 	if (ret)
 		return ret;

-	return err ?: UCSI_CCI_LENGTH(*cci);
+	if (err)
+		return err;
+
+	len = UCSI_CCI_LENGTH(*cci);
+	if (data && len > size) {
+		dev_dbg(ucsi->dev,
+			"Command 0x%02x returned %zu bytes, using %zu\n",
+			(unsigned int)UCSI_COMMAND(command), len, size);
+		return size;
+	}
+
+	return len;
 }

 static int ucsi_read_error(struct ucsi *ucsi, u8 connector_num)
-- 
2.56.1
