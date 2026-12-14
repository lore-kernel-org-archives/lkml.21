Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244971;
	b=P7ecvXEuUftFhYP4Jig39DwY/GA/7ITeWn1OM0Q0dsGD+QT97l1M3xXd5kO9LNFaFoZO
	 zrHk57D4Aq85QSKDes8PLO+5qLM4bBJTUL7oCGrPhL8Mz15/j+VcmwSl4k/eRGv7QTX8l
	 pQKssSswL3Gb5xRHk8BqqXoAdl2NpSW3wIP7r5ClHPI5DibDlbbJ25TPCGWF6pQuNu8i2
	 tvpuTBWiT56ZrSXVOOTECRnJYRzUHM0NJMMOAQtVxchI/cstsWSRxuM1PLpAMcV53wWCs
	 6yvZjQqP8x5YGuP/hbACyBYwbh88BI7Ir904gVmcWHG2TAIMGwxU4cyL81tlobebipg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VsadZCEXN0jUYxuZ0kmutgDo/uOQp2v+oC6adfNrAjE=;
	b=f8PbOCs3SG9pe2rswpuiWRj5RYUQTHsXo8SkhUDIRLOL8B8M/IzB++NREsMtZA5yFy7M
	 AYATpkh7cresHUJHdqNGwnUbM/Jg7MEPX4+PdTn66i57a0rhIxsm9SRQsQU74Q82zQTkp
	 GCHj6boJ0ft6AZaFrOnYQy9RnfxBdetqjgwj4PUo7tV9jhEFwzrRX9XpMaeXIRtInAN0g
	 Df2Hujft6PcF+K36E5OJmw9FUuj8xZdeOBT9ckbMdB7UATbSevyWkBah2W9t3vgBh7ONe
	 wGsOEqZMqZgW3+ps92upz4sGeyWfDfHDYlwavWiMf8UOstyLMh0PQO4tflI3BiqHnLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WU+XF2Qc;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D75E606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D75E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WU+XF2Qc
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c516a574bffso516940966b.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244970; x=1797849770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VsadZCEXN0jUYxuZ0kmutgDo/uOQp2v+oC6adfNrAjE=;
        b=WU+XF2Qce/UInB+g12uOph4VsTCxWRQdxEu4owKHit67ACIuvzoZuGX2gAeT6EfMEK
         f70Wn4LutBFn7Du3h0eEvusBtDggx/b0LxrV/iCQAW8bctHw1GbhITzFfPiXNp+m/LnH
         J2H4E0dDiVxjzFzfX1aOjf6EYjGz6edcXeu3fG94PSK2G4MbQKlGMIT+ppQDbQIYrYX0
         iSNeRjPYFYH7W5ooSdkAZ1r1ZP3sneWSix+DOKO//wtibwq1wy7FKAUy2NdQqWZO0cT/
         TBy+x7/3kOE7mxsvILCYvfoeg7Da/SxbH0IW6Z3LEdweg/q3qBNTDl2tRU3n1uRfbF6c
         ZekQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244970; x=1797849770;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VsadZCEXN0jUYxuZ0kmutgDo/uOQp2v+oC6adfNrAjE=;
        b=gKMK86J8UOOnPOEcM9zYohnWYuNPvvBm01sgoBcLEc0FUGoIPanAkCHuSgKSh5mPmA
         ij75Sckd6Xok5AbP45Sjqcp8FrmgvutXp7jZx965eOwIJKoENyMcaoz1/ycoR7xOB1ou
         iSwvPLQCkVsnVyMPysn3qR3uyGVk6a0ZCNcsCsNOQRScldKn61NLLZkohp3kDg7eysM9
         baZNVWuvtAgtLMF5Vb99GxU0yT3xGKi9eOedODFAzRuIx5H5oIPrflVtmGiHjBlRn93H
         +rG6bAjIM/F4WVytpHTUgY6HUeHiH2aLlS23LDBzEoEQXHvw757/ASBJo0kiGM1O4bna
         KhLg==
X-Forwarded-Encrypted: i=1; AL+hErH0DHQPeCzxTAhA+vCJ1P0yFjjS8CMGyYZ9ygnrQ3XbsTQVYrYM061x7vRwqqIlrbtCUQcL2Yiban0lFzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8Jg+AGPGhxMq0qjyLzxSMrr5jFgDvhy8YVAfzqoCoDDFgHsAj
	mb2lkn9dTmvsffn5H+arr6kFl9YR9zYkBa/uNGwjrKJsWX8Gt3L5Exq4ss4kNxKbTlrirQ==
X-Gm-Gg: AZFdTZfSzPGpQKZ1SJ/f0o4PDFelXMLhpYkCHjd3Wt/cD9WkGmFmTS1TL/juZl6kSCL
	w9ifzJ9PfDNc7v4OMW4pYR6Uoy123tbCjKYQjvvZLg2GhYvBuLxS4A6xPLJ1TLG5FQNfttCArcC
	bDWW/joRzpGWqKmVIV42ibN0GHBcruE9wePQ9hjnLfAN4M0Xl7bZtJTPizgkhfV0MynvlY85o1L
	ln+eKS/ncIS3U2C6thd1LjmbUiX3B0ljpH+0dpK5L0a4jYgWIviKHtdUEk9gk8bA4oX55o2N1K8
	n2tnbqTChRWU8AZbT+oShHq4zK8QzAHGA8h4+cXnNLwiOGcc0WANC+t8ZSLgaWrHKOpFcrXjVsX
	3imd25uxtwBn84ThMaZS8Ia6Q4q818ytTABs9bp9oDR3WAU2Vz7m+IcCApUoIYKKZKy3sEbAnCL
	nM5odN86RCQsepKMm5ajG/NHkpDaXJZouciF8T7xjXcemV06YliCFEjxP21dyu2R7GLt9oAl3TN
	dco9H1kZXIWnDzuyV2moVLjkNqInlqCfCZ77HhuxLwL1U35CYueVYCsyNJUU95PqNz1T0doH7pB
	2TBWBjW7xJb6uRbUwoKF5vRCp3u40NT/8Q1UaWWyLZNZaIHYdnun5YRjcpPiwDDjYPpEwKle
X-Received: by 2002:a17:907:519a:b0:c55:83d9:9817 with SMTP id a640c23a62f3a-c55f397dd13mr349371266b.9.1797244969730;
        Mon, 14 Dec 2026 02:42:49 -0800 (PST)
Received: from localhost.localdomain (173.242.112.181.16clouds.com. [173.242.112.181])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3cdasm166324566b.41.2026.12.14.02.42.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:42:49 -0800 (PST)
From: VeroFess <coderzeng@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] NFSv4.1: Fix error propagation in referring_call_exists()
Date: Mon, 14 Dec 2026 18:42:41 +0800
Message-ID: <20261214104241.215502-1-coderzeng@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Haibo Zeng <coderzeng@gmail.com>

Commit 8618289c4655 ("NFSv4: Fix a sleep in atomic context in
nfs4_callback_sequence()") changed referring_call_exists() from bool to
int so nfs4_callback_sequence() can check for negative errors and
return NFS4ERR_DELAY, but left the trailing '< 0' comparison on the
nfs4_slot_wait_on_seqid() assignment.

When a referring CB_SEQUENCE arrives while the referenced forechannel
call is still in flight and nfs4_slot_wait_on_seqid() returns
-ETIMEDOUT, '< 0' evaluates to 1. The loop breaks out on 'if (status)
goto out;', and 'return status < 0 ? status : found;' returns a
non-negative result instead of -ETIMEDOUT. nfs4_callback_sequence()
then continues processing the callback rather than returning
NFS4ERR_DELAY as intended by RFC 8881 Section 2.10.6.3.

Drop '< 0' and store the return value of nfs4_slot_wait_on_seqid() in
status.

Found by static analysis (Invar Verifier).

Fixes: 8618289c4655 ("NFSv4: Fix a sleep in atomic context in nfs4_callback_sequence()")
Cc: stable@vger.kernel.org
Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
---
Invar Verifier excerpt (ensures: wait_err < 0 ==> return < 0):
  error[E0401]: function postcondition (`ensures`) violated in `referring_call_exists`
    --> fs/nfs/callback_proc.c:525:2
  524 | out:
  525 |     return status < 0 ? status : found;
      |     ^^^^^^ postcondition fails (status == 1 after `< 0` conversion)
     = trace:
         |- fs/nfs/callback_proc.c:483  enter referring_call_exists(..., nrclists=1)
         |- :515  status = nfs4_slot_wait_on_seqid(...) < 0  [-ETIMEDOUT -> 1]
         |- :518  true   if (status) -> goto out
         \- :525  fail   return status < 0 ? status : found

Tested on 7.4.0-rc6 in QEMU over an NFSv4.1 backchannel proxy:
- Forechannel reply released after 0.10s (< 0.50s timeout): referring
  CB_SEQUENCE returns NFS4_OK before and after.
- Forechannel reply held past 0.50s (-ETIMEDOUT): CB_SEQUENCE returned
  NFS4_OK before and returns NFS4ERR_DELAY (10008) after; retrying
  CB_SEQUENCE once the forechannel reply completes returns NFS4_OK.

 fs/nfs/callback_proc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/nfs/callback_proc.c b/fs/nfs/callback_proc.c
index f9362f740..b8066b568 100644
--- a/fs/nfs/callback_proc.c
+++ b/fs/nfs/callback_proc.c
@@ -513,7 +513,7 @@ static int referring_call_exists(struct nfs_client *clp,
 			ref = &rclist->rcl_refcalls[j];
 			spin_unlock(lock);
 			status = nfs4_slot_wait_on_seqid(tbl, ref->rc_slotid,
-					ref->rc_sequenceid, HZ >> 1) < 0;
+					ref->rc_sequenceid, HZ >> 1);
 			spin_lock(lock);
 			if (status)
 				goto out;

base-commit: ba92c8e1771d5abde20da68570e7a5b1a2c63f1f
-- 
2.43.0

