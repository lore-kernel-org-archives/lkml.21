Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797528989;
	b=mUcCT5dkcb383GObtBtJv4gAmQsDN9yxgA2tIezeHXhRpjLY66KMnEvZBIm6UK5H8BXL
	 WlEOh+OUhyQuA9zoYVYcTKxN8/lIa5+JLVLz1rZBoFBITViAiiMjG0RmEb4dWevo1Rwoh
	 bGrZ4eeehWnQ7VK+UxCE/l88lINlrqjUdHKj0ht+JB+fPo7XNnm9LT9tdPqJnvKgiSTpW
	 U0cTMzEj5bamemfxKa0byUwpFcsjhPiXx9LhfOFYrJT2TMA3V3+U3626S2TvmMQQ+D/MN
	 y96Kb5WtYQQuWqxMctBUHUwKMbcpvxzF4ae20TifRp7n53QDYt5kmnwX3kBJH1wivlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OCSWviZxIqNEoZ3hYV5Dxt9ajSrz7GyFEhWKkf4dL18=;
	b=wVBpXoCRbfrlG2cOBbcdY9pM89lcxi12AQGHCRuJmzyN3bmxbdjc9NX3t4FMYHUMD6Cm
	 jEdBjUAnIKUQEE4psfGod0KfTso9sahBbdBdPK6iXWAUvvZ3nIuH9wyYQLFgg9Knp5wZe
	 zJIe9JPKT1Qxtg+zgJCz90etcP5mlysqe7novdjVd1WWpNEq+JWsiga99Iy6dPcYOipbW
	 jN6sXD9LJo+QhsRMMC8qtJw6F8cBXWr8QNByC0mmUMncIORMAyIxIzcVGWFtwXk+mVVBu
	 OycZ9Uv2n2+Jv8pLSdlzuitUyH9MYT9UOrlgRpyEXNcPsmCiwJUXq62Otxulot3kE3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EG18vGVN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 376BE606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 376BE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EG18vGVN
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71dfdc6c0a2so667935eaf.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:36:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797528988; cv=none;
        d=google.com; s=arc-20260327;
        b=Y2WiXtRpuMaaYbKGrRf44FCrDfwu/8t1SzGRjON4p9Bh9WeevzI9q+AzHGkH1XxvuK
         wE28e/Teyc4/DowOm87b0SiwGLZnbe0Mfi4SBjcgPvyDRibKeXCFEGbk5TIwDzcPyF/V
         8+svGWbRfQ7JDJHKfkFabJk0sdVGrFoONjM/H3JkJjkHN3/GrX/OTAWMVW/ztXU6m7HP
         6zVNkF7Jhyd8b04+R07yGOg83jjV0ZaKdPOI87wgCwJmJxBQEcpbBadSyR6Zp4ydFdc6
         4iSHiqpoMjP/VVuZP0ew1eQuBjiWrI8evVgxJsPyGY6LQhhNY3Zn74OyXfVsulC3uvqI
         z29w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=OCSWviZxIqNEoZ3hYV5Dxt9ajSrz7GyFEhWKkf4dL18=;
        fh=yaCkhGxX4r7ghlhBPZsTyM4495uCHgWpZJBFxOP5P8U=;
        b=bJyBux/5WhZu12Jamnvg5q0JDntyaIxvMRR41RTMOobVs1Sm1Vz9fov0pQA13lST0I
         6+imUbtqBq9H6RaOShJaavaFpUHZx7uJODFBuIbBOpn+mFgj2thvz0PbwMMqF5gzmXCs
         f1z960nH8b8dVmgKsvzWcvu8lEN0FsoPopQN7cr5dxQzZto9czzbdvbV4+QlwBmtoNd4
         blefKDymUpT28cVhWP8Pfj8eIb0HFvZbYBQgy3KSlZsULE/u1FntUPTV/dwaydtbSAdg
         /Fv5b4UM0okpRYPu6aCoaXjrefVWo3gTVesZ+y/m7hfxDUdfgwVVtsqxzZ3z0ego9kFN
         Yzqw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528988; x=1798133788; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OCSWviZxIqNEoZ3hYV5Dxt9ajSrz7GyFEhWKkf4dL18=;
        b=EG18vGVNTUSf3Bt4GCG9QCs/cC95YeFiFPcKLS+p+Wqg5T8BgeZLEqNa1c/a1kDk4g
         bBIBkRz2F+O1RGd6PKO6w+rXkmFIDbWxLZH8X1pyWv9oqHGZgbu4+qehF9Sh0rWPI9Mh
         caK63eWdkiVhyJJCw7eyCWOPyRKxPZvq0bj+9yhCEJcC7rVz28Dkk/Q95vdR+1VT5BUH
         vfQQuj34fjSdD6XB2o7uotKeKUS1wu+ipguj1zh0dc/fxcOVXXz0+4Y3mxFUu8RKddOS
         yBefX5EJ7f7z+rhvFInn+6TsyeqWYcqjP49Fnhz4kVPZYGHEdZ5KZWQqc7Y76x3SYspQ
         /QXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528988; x=1798133788;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OCSWviZxIqNEoZ3hYV5Dxt9ajSrz7GyFEhWKkf4dL18=;
        b=0Wu9BH3CWkH0r50/cqiS9qgMawLuJGlncI+W9CnZK7aux14rpkqz/N9j3iXrrM0Zls
         mAV+8v5FiODAPjJSn2thf8jD3vG4NkPziZHVipuJ3t+7OHJjkl+QbpFTJo1f+DgDRfPy
         hLCoVaqmU0CB/qUSfgYU8/Qu3l1pj7cTyz+pSrJjjRSB+ATMdd7sDLUEiYGJ2aimHXLN
         ikF4PYR9//GaloL/ry3ij4UTW2Q0mf9TVHH6gHZW08eoJU8ExsCikDF3SLkz38eEI4E4
         +6F4kTB83/XFYfxbh4XPzUBVq59l2JQbutsmxz78cdUbpQQ53ZW32Vyl09BFlVgW4Ss+
         Phrw==
X-Forwarded-Encrypted: i=1; AL+hErH0PTclPpr+pRwu2kurBeD323Sj5FMNE8VLl4vuSlpsK1YzucvLzywyG1WrY68wWcobBH5XTrSYL/FbsJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFW2nvKouyUHgI3ilw2RQJh5TXZ+s75+M7+remSQMTeWAMc32Ny
	21mf0SAWL71jVYLtjoLn+gRbHUznxRc0g8wFgTp8GU907kbOy2MvlYFJN2lSmEp3/79BdEx4se6
	J8Yuw2rK4TYwK0r/MoZLGmhi1X64dtPs=
X-Gm-Gg: AZFdTZec3mCKUBgT/oAbccmjgW3XBs7w3BHXOz8qFB6aWDE4fNaDUQOI+5VO4MZiD+4
	VPz2XDVrPF7zl88u7eKJ/uA9g35FCgiLuD5SBRTXjguRX45ZweNFH7hDcDMhOYoDU6FnZ88G2N9
	OniCgCvDVOv9MfItPnglYcqW1kyBCKRDeS1jKEV6dZL4hfdKDdywfTnC52YnM87h1nVkNMU/cNt
	hZdHj5utsrZ2jduZrzxAYRRrpGyQgoHMLeb/0NVXfB/EhkXGfyOcrI2Sm4Ylo6YRSt9ZIr+XsHn
	h9NV2sJmOrSFnc/gCpgQ+fvkRcXTROR8Sy0lJdAdmRtf0nuRITWgD1wbQoEnbJqtha/0GKH0uHy
	8kLOnRIJL/RLSEg1FNTur0hN2q5zE/M5+SQbQkVumuYxnfSJQXved8zeM236Dty9c/BOQxEnIoL
	wS3rGrBbXbQvh9GZE7y52Z0G++Fy2qX80lc0S3y/sTMZK0c9U/YuOIX6IqPSETC1oKFSHy4D+Nb
	DWVeNnyKWPuF/5dGn0vJLuteb/W8Yge6jTd/MOf8KXmWx6239M9cLIwuJqljuNNaQuxKjc95QpL
	CQ==
X-Received: by 2002:a05:6820:2913:b0:71a:ee76:d7cf with SMTP id
 006d021491bc7-725d55312cemr1703844eaf.20.1797528988054; Thu, 17 Dec 2026
 09:36:28 -0800 (PST)
Received: from 1069041636629 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 09:36:27 -0800
From: matti.paksula@gmail.com
In-Reply-To: <ax_IN3a8rwffYnWP@black.igk.intel.com>
References: <20261206100349.15-1-matti.paksula@gmail.com> <ax_IN3a8rwffYnWP@black.igk.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 09:36:27 -0800
X-Gm-Features: Aa3M54o4H1nK78jJKyDOEhDAMxJIQvhXww8mKw6fqVw2IftSfFUPO-QTXUf8g7E
Message-ID: <CABE=HBkcYoWQqs_h3emTqEhAQeP0-n=4LrGbptt6BcNoVeBhmg@mail.gmail.com>
Subject: [PATCH v2] usb: typec: ucsi: Limit ucsi_run_command() return value to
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
Changes in v2:
Use dev_dbg() in ucsi_run_command() when a reply is larger than the
buffer (since UCSI_GET_ERROR_STATUS legitimately returns 16 bytes into a
2-byte buffer), drop the unrelated psy.c check, name ucsi_run_command()
in the subject, and rewrite the commit message more plainly without the
incorrect EPR > 7 claim.

 drivers/usb/typec/ucsi/ucsi.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 9e453d216..430348caf 100644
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
