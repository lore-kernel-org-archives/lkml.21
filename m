Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796465766;
	b=yQElTDq6eBoGzU79UpRGk6vSRCgXtbbjXf6RAaPBjRJsyXuEvWdhYm8ykSyDDYyd0Szw
	 UiUUy9yh/tVKjvgKjNsiLW15P7/W9vPmadBW34pzh3Q8eoFwewVrGcEf+3gLZEFUb5LSw
	 ECj2wV4OVMKKX1egzVS/3wgoLyyloBLBWPiSbHIFE9314dLphwPJ3mmJw7nCMNRRcVOHL
	 9RaAG4R52dta4y4SrSUHQNCp5y/cu35wy0NQAiazyKIbXL5S0ay+VpwNifcAnWB1WxIMU
	 Xs/k3HVEnHsgPjsqhac/nKhHcw0JDhwpN4v1F3S1Kh3H2AlSD3MlE56mPJsLPp8IrHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cUaDFJ3QFgWke1GCRa8nvb6njB5qrn5HisYlRQUQ3DE=;
	b=gy7wOHgP9M4QTf811cHsnM4eGkZfSjr+FTcpWgmbimSpNrW3iw4Rl7IXX8wZ3MGb/B7y
	 qid+J2GUsGxppXBqOCJ2AFNqnt88G01ydA7NPDGrWjAVgEVh9gVuav6hpB2m9wsXhq8q/
	 nYII0UBCg+FbP/AHFCWep/V2jaUi6QiFGkBl8z69SKKu3kve67oL9EXLknGzmqyE0LBq3
	 W0tEoAIXpPYUssAJtZQSKtXOzcoWsoMVF/EqICBkDHLUwbHZkudnxCEdzAL33V6M+gbja
	 vs8ieEAe+/AlgfUX82DKI6Y1OCxiCvR1dQbFo13ZVE5Bb4QbrBVdf5Rfr22EVeMul5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=c8A8jTnp;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93960606A33F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 10:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93960606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=c8A8jTnp
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf36e63so2501924eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 02:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796465762; x=1797070562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cUaDFJ3QFgWke1GCRa8nvb6njB5qrn5HisYlRQUQ3DE=;
        b=c8A8jTnpWGaF0eyHleSDY8WOpHBPsEBAP+83oMalIRY2EYXq43y1HoOGLKkcn8peE1
         91bgRdqY4H+mXqkvQNKjC0Ls0vdmV87rH+JpGGDrq60IGnmLCwyH9oTOoqHP/JQ4MQR9
         cnRTQdcqUE8HUZAnnA92ZI6kkx1YjF4s/8w5w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796465762; x=1797070562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cUaDFJ3QFgWke1GCRa8nvb6njB5qrn5HisYlRQUQ3DE=;
        b=Oxinl3wkl0vU3PwnxGFmHFUrasBbeFZCX43drh2KRoPYUTwBBnL8+FNsezsof+mlif
         WHpN6IfHm1pM7rFfCtbfUMTOPaxCv2t92LS7Ew6ZtnrnXzHHI6eN+pk2Pk4aZdHbo1N6
         z7o/XxiSK8jqfATtt/v/ov4U+FF4httJSiJYRFqrZs3ZmDofkdEcQiN6cIoI8ySs4XJh
         5nB/xhpy0XlBj6U0q36wc7xMWhU9KVrrN34ckihgPd2ot0HBL0ScRMVm4iZMN0v+8Rru
         YGgD1NS9AgNz5+vc1GNtcvg+39qnkhX6NzWG+w5gf3QYTQ3ppGzhItK5mz+V/m86B7el
         WU4w==
X-Forwarded-Encrypted: i=1; AL+hErHugA19ys9sfDoJiT1NW7tKRgzsHfrYyUDWGjgSxWo1Xpc3171gfaw7Tkb+i/hopO7iS/xq62YqIQxhyIw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+l0ULWEguYE4rtSf1WuLx75IKuD5yKKPj7cbqdNljtZZtPqzKJ
	X+VLAO4S8U9Dl1quzgsgFP/5ut85Qpy2Fy+GM3JSPgc+zhjFBUuWM5W812Ixr1oRvXY=
X-Gm-Gg: AZFdTZeS7lPBlYrdWTiT2mxg0uY7lCJ/2tHVVA0yqYJpmtDU8mmddHisJV6QxDZzmpp
	ABZDsuPwt2n+mrHExaSGOxYqhKh6irjplnxrYJxsUGlcWlbiaipd2vl0QodfJiGdKCJaA+GuXq0
	orzmgQ2IoOnr5zesYrrdU/WhJXYZWh9paxT3lV3tbTUS6YXoIPJNmXnA67zI1ao9HXYe8+Rl6mr
	zw9M8ugDwJGVc0OOAUiPCqLlEqezZ9bOZfDn5Pq9wersq+NOsfOfgZYcSHQiPa+tjcNtcwRBH1U
	c/K4qtomSTwcjbxdDS7CGHH4XDA8peazZG/kG1O8cqSVldddYhUndNSf+tzW177DSr7e+Bp+UOJ
	NMyX8+AfAA98YGTLu4pVT9vO2sErYPAt9Q1RHe0cItHh2LC3/pnsN7tWA9vgi6TqhMFSSM6wXZL
	naVRD6FMSuJghio1EKsgqVxIt09IVpT3NAGBELSLkoeaJUsWG3zJOPX1uetrf0LWODkd9wFgmni
	z+s0SRKWJddcw1Nlkns5eGrqIU4tR1C4siong12trefnuOnLtphUi8RzMi9B5G1DXJfBhUrIYxw
	mkMJPONSsOMeM0SVCeTArjw7sx4S1hidSI8qW1QaZPEAfg0s9nYG8D9OwE3STCF1ECm3oTnUwmJ
	momMLCvPPS5r38EoIV2SwTXILcDS8QDoEgG6j/j8kkC5SOZSu7+2NjZyHWoTA4mjHbYKvICwCGP
	eRfrlAfLtNKw==
X-Received: by 2002:a05:701a:ccca:20b0:1b2:373c:997 with SMTP id a92af1059eb24-1b5d7104e9cmr4128658c88.25.1796465761519;
        Sat, 05 Dec 2026 02:16:01 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm16807162c88.8.2026.12.05.02.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:16:01 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] smb: client: check the cifs.spnego key lengths against its payload
Date: Sat,  5 Dec 2026 15:45:55 +0530
Message-Id: <20261205101555.227652-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cifs-spnego-key-lengths.20261205@iiitd.ac.in>
References: <cifs-spnego-key-lengths.20261205@iiitd.ac.in>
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

The payload of a cifs.spnego key is a struct cifs_spnego_msg followed by
the session key and the security blob, whose lengths are in the header:
sesskey_len and secblob_len.  cifs_spnego_key_instantiate() stores the
payload as the request-key helper sent it, and nothing keeps its length,
so the session setup code has nothing to check the two against.
SMB2_auth_kerberos() copies sesskey_len bytes from msg->data into the
session key and sends secblob_len bytes from msg->data + sesskey_len to
the server as the security buffer; sess_auth_kerberos() does the same
for SMB1.  A header that claims more than the payload holds makes both
read past the end of it:

  BUG: KASAN: slab-out-of-bounds in SMB2_auth_kerberos+0x3a8/0x5b0
  Read of size 4096 at addr ffff888040f862b0 by task poc/9451
   __asan_memcpy+0x24/0x60 mm/kasan/shadow.c:105
   SMB2_auth_kerberos+0x3a8/0x5b0 fs/smb/client/smb2pdu.c:1809
   SMB2_sess_setup+0x1b4/0x470 fs/smb/client/smb2pdu.c:2087
   cifs_setup_session+0x49d/0xaf0 fs/smb/client/connect.c:4240
   cifs_get_smb_ses+0xf4a/0x14e0 fs/smb/client/connect.c:2535
   cifs_mount_get_session+0xc0/0x2e0 fs/smb/client/connect.c:3660
  Allocated by task 9458:
   kmemdup_noprof+0x2b/0x60 mm/util.c:138
   cifs_spnego_key_instantiate+0x3a/0x80 fs/smb/client/cifs_spnego.c:28
   key_instantiate_and_link+0x314/0x330 security/keys/key.c:544
   keyctl_instantiate_key_common+0x240/0x350 security/keys/keyctl.c:1228
  The buggy address is located 0 bytes to the right of
   allocated 16-byte region [ffff888040f862a0, ffff888040f862b0)

Check the lengths once, where the payload comes in, so that its readers
can rely on them: the header has to be there and the session key and
the blob have to fit in what follows it.  Only an overrun is refused; a
payload with bytes to spare after the blob is accepted as before.

Only the helper that the kernel runs for the key, holding the key's
authorisation, can instantiate it, and the type's vet_description
refuses cifs.spnego keys created from userspace, so this hardens the
client against a buggy or compromised helper.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: f1d662a7d5e5 ("[CIFS] Add upcall files for cifs to use spnego/kerberos")
Closes: https://lore.kernel.org/r/cifs-spnego-key-lengths.20261205@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/smb/client is the
same as mainline's, with KASAN; this patch was the only change between
the two builds.  The reproducer installs itself as /sbin/request-key,
instantiates the cifs.spnego key with a chosen payload, and mounts a
minimal SMB server on loopback with sec=krb5, as SMB 3.1.1 and as
vers=1.0:

  before   16-byte header claiming sesskey_len 4096: the report above
           with SMB 3.1.1, and in sess_auth_kerberos() with vers=1.0,
           4 of 4 boots each; a payload with the session key but
           secblob_len 64 and no blob, and one a byte of blob short:
           KASAN in _copy_from_iter() as the blob is sent
  after    KEYCTL_INSTANTIATE fails with EINVAL for all three, no
           SESSION_SETUP goes out and the mount fails with ENOKEY; no
           report in 12 boots (the first payload 3 times per dialect)
  both     consistent payloads, exact and with 4 bytes to spare, are
           accepted; the server receives the blob they carry

The patch applies to cifs-next (9b62aa64ed00) and mainline
(c3500c5ef648).

 fs/smb/client/cifs_spnego.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/cifs_spnego.c b/fs/smb/client/cifs_spnego.c
index 44c407275680..69c3e3eecea4 100644
--- a/fs/smb/client/cifs_spnego.c
+++ b/fs/smb/client/cifs_spnego.c
@@ -25,8 +25,22 @@ static const struct cred *spnego_cred;
 static int
 cifs_spnego_key_instantiate(struct key *key, struct key_preparsed_payload *prep)
 {
-	char *payload = kmemdup(prep->data, prep->datalen, GFP_KERNEL);
+	const struct cifs_spnego_msg *msg = prep->data;
+	size_t len;
+	char *payload;
 
+	/*
+	 * Session setup reads sesskey_len and then secblob_len bytes from
+	 * msg->data without knowing the payload's length, so check here that
+	 * the upcall sent that much.
+	 */
+	if (prep->datalen < sizeof(*msg))
+		return -EINVAL;
+	len = prep->datalen - sizeof(*msg);
+	if (msg->sesskey_len > len || msg->secblob_len > len - msg->sesskey_len)
+		return -EINVAL;
+
+	payload = kmemdup(prep->data, prep->datalen, GFP_KERNEL);
 	if (!payload)
 		return -ENOMEM;
 
-- 
2.34.1

