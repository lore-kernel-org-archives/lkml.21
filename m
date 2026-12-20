Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797770293;
	b=3iCxgKfCUl3sOtsi/Vkr67lOjv0P+1wKWZixUyYGVtblxzaYC32KwwgRnY+8vcj347ip
	 SLqAmJkGEjkuCpnhWqyvPval2J5kGeuIHTE8+E/CHESwsNn2ASaKvg1CPYMZptDJM6kv2
	 CnY7Vf4ZbjTa7u8srYKJBwjcOqA13MOZbriHdgwFsWkynYLFiNl8KjDGdk8Y9lukCAWhN
	 RX77pX0CV4Ht7Sezmj7llYFfukHeW+t7x65cKhuEv3Y75aP6mQMo3c5+5U+drGSleSsl2
	 MugC0qfsYASzST03Afn43tuRGWjEKd/4HYTPlE5Pl13BHtQ+gLdBL1nnBZf+ZlTfZMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797770293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=e3WwLyGhdovbT5BMjf7tY1hsmumH5h6PMoAY/P7zSVQ=;
	b=ELMlVgcoHkcc9xNJ20oHdcEIniuYGJL5NR2gAVLsyXJgtfo95HZ++oaSir7g0f8Iq5SL
	 MmUIewevtDkknB0UsztFqbKkx7249SsF1V5Qy4Qj0C75T699WuvN+c5OYyuonLR8YUeeU
	 wrNPh5yPj7KSryUHM8QgZKOKAidINd7j5Q8bi7lxL8BcH3ZsDVJ/Lv1l1bw2iMT0AEQ9t
	 3AftZiGoNXCIVp0xvppLMGVoGHBQv5qAkQL41spYiWk3slOPK7fFBjLX+8+pTJxk3AB4B
	 bUtnU9sSaNu9Y9YJPB7toVEBJGTGmpV1On/I9XoBq+zbCs2MxATil2jrngG9j+AfT2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xcgp/8Bw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A229606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A229606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xcgp/8Bw
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-680b7e35fc3so2963810d50.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:38:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797770291; cv=none;
        d=google.com; s=arc-20260327;
        b=bJSdJ4T9ib69v1DxbbssdfvXuKF9ltOFUbkzuUdVb+EZgrIDymZB9N9p+MEBtzKRlR
         vVRjBSS3at/RkTUzCa455RE4tXluLO4Bdzd21cl0G28ZmZ/OigZWCLst1RkBaKYGPOem
         zz7CFH+Xm7u6b9zXTt6dKxK9lCIDv2fQNE7M1B+SeF634oHXWfmohBEfpXWsn8M059FC
         tIJR3Fw0gqWhMZ5Rv2G/CwjWO0pZt1LOmcourJOHCs3jDucaVThPcXOv1s1fgX/9P6tt
         pxClK5AUuLqGx9Z8k7o/yLXGij9vxXRwayn7ucGCEXHybyL1aHxz8U49WRCCGFNen11d
         WH9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=e3WwLyGhdovbT5BMjf7tY1hsmumH5h6PMoAY/P7zSVQ=;
        fh=i+zQf0qTKwSx4NhV14jbtogiM+mK69m/ixox8wnKU9E=;
        b=X3c6CLc7qNl+qwPd4AS2d+8HF5K+roLpScr6GWQR/uvbxuIWVSL3zcmc8dh+YkCjgW
         fo+Gigx5q1/rN8u24hkFSfg+26XaMIdk4a2Ans9kjtgi1akt/ibwh6I3qyio3dbB0gC4
         7dUv7xydlBtl8As/P4lvWytFNWFonR46lOvlx71vlfTRG8bugg6zqYHkd+Yxbxl/eIQG
         9y91dqHZlQ1gzcl7LlOopYQJrTjqiUoG3mc5eeqonWlLLpJx5juOe3kFMflI0Ad7cYJn
         +jgDoHpfrZ8OVGAW+SfaVNkcmYeomSHRQuaSPlxb4TiadIoPF7kyBqNxfusBrlvrwH2g
         LBRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797770291; x=1798375091; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e3WwLyGhdovbT5BMjf7tY1hsmumH5h6PMoAY/P7zSVQ=;
        b=xcgp/8BwvXh6XqmrMuHlY3vixPklhOfIpyZKHCEvxkiyUWW0QadWPyvXnBbOh4llS9
         ktyb9kSpkuLpzbrRHxM0PXrXP4NJwTW4LJtFzfS5KQSxR7uEo0qLFUpkPyZOg/WdM7PM
         bZmGhMXbsDI3qW+1hUbGXJ3GVXENXF6H5VMGOxHcCMGqE2E2yuqSzASuSUtX5LeZIAeI
         9QUYfhJ+oTurfU9pBqmsDMRtYecMgULlXS6UB/z32YwqClxLturA6p6h4h0PlRRq8SM3
         j9I5vdP5QlkaSKepKj4kuQecNR68SjgMfYtj1Tp7DX8kVXAHiM72mYmahEMsfYHe2mj6
         AYWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797770291; x=1798375091;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e3WwLyGhdovbT5BMjf7tY1hsmumH5h6PMoAY/P7zSVQ=;
        b=1DEDhwJl1tT6fagKVG1Dm2kHNRle5VY8dg85o/qVbPxgROY3l+Vk3yXg7reTXNwjVR
         D9Qz7ZgmYBNEr/jUEkvsw1q5Km6grEhClHFSqeXhVnFTB22aQeGMg5HGezpp+Ba/slhK
         aKYk0cmvM+hN7p9Nf2dspwDt0RX0AFUHqTSf4PQPycIkFzLto7DajeTYlSiJ1PKu1LTf
         EKfR8pkuasTWLdLcJJ5R5LCS+ftN0pRqlyvksbRYjfmM97kZXVGKEdjxunnBsm9GAIQM
         CEP5sfmsF/8nIcdrcGn6AMZvn81enfHR9oeBrUKCblCspF5rQKuDm031UVh/K0wpH/95
         //jA==
X-Forwarded-Encrypted: i=1; AL+hErFfCL/rQ8h1oV1Ns1q/aVUUUV28YJy3SQkrqwwuTyKu/MMz7385qifNJTRDehRFY4/nNtviqU1SZxKdero=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9jf7+knjOz3QbRhUzjDCMmtkFIlOHc+QuBr+THujSBzIZgqXH
	Sah1exomT9oXOIKff+G955NhMK4lnxpGjFw4tFeg8VB1QgQhWC1wy18iCHrIXz9VjztrTY3SsBT
	6Yxn5FYVmu6IWrB1hir7U20ZGILKumVQ=
X-Gm-Gg: AZFdTZep8RqwCU6f3bYa6LpzI4Vqqyz0Ds2ID8ovVuT7M4S0ikhoc8RUiCfG186OFcV
	FDyDihtROdKX+SjbpXi612diGm5qBfkrDJ4h+LnK1A9tfMWA5IfOXB9kl7BmlTVHt6wgs3o9NXE
	8osgIoDu97f+XxTD4CbG1Oc/Y9t0Pq3XAJ3zxkcz9h60szMLTeNrlYB6ZAxR3VyOsC8os+TqzYK
	LBCszNKOPudiPKwQoaKko4UtdOzOm2l8HyRutlFUpiE8K05VE6FaC9XIO4H1Q2RiwDCSdzsbpW1
	kWT+qQBY7IdBzu7RBY+5+f4twUXl52t12j4aqViZUVXl5XHpsR52486SRBk4xquZY57Vi2m3Zz+
	6OgVYeM/E1UTYPLEEIkTzUt2iBqAYu9NM9qjIKo2mOmWRbOBNnu3vYZAGtqI7/DGvyc2tqNvmlR
	v+FpgWa2pd0YZ1l9mA+Gss8G/7L/ew8jIFzFHT
X-Received: by 2002:a05:690e:484e:b0:67d:a4fa:86df with SMTP id
 956f58d0204a3-681d9e9f6cfmr722677d50.99.1797770291302; Sun, 20 Dec 2026
 04:38:11 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 13:38:10 +0100
From: David Fisk <lord.xidious@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 13:38:10 +0100
X-Gm-Features: Aa3M54qNhvX1j4BSAKChFd4SHb8bUDwJ9dFtNWMAe3wC5WJrGp2HbqtPGTGWXXQ
Message-ID: <CAJiLh+2fK3XZn+Q+YPfnDLK+f5MhGFU_PkQFRUZMzHgL1xnR+A@mail.gmail.com>
Subject: Re: [PATCH v2] fuse: check the file's errseq cursor in fuse_flush()
To: kurath0307@icloud.com
Cc: miklos@szeredi.hu, joannelkoong@gmail.com, jlayton@kernel.org, 
	fuse-devel@lists.linux.dev, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org, ericyunlinchiang@gmail.com
Content-Type: multipart/mixed; boundary="0000000000009a08b00663100397"

--0000000000009a08b00663100397
Content-Type: text/plain; charset="UTF-8"

Hi Yuxiang,

I tested v2 against v7.4-rc7.

Setup: fuse-overlayfs 1.13-1 (same package Eric used), a tmpfs backing
directory sized so a 1 MiB write fills it with about 4 KB to spare,
then your calls.py from the first report: write 1 MiB, then one of
futimens/fchmod/fsync, then close, and print what each call returned.

Unpatched v7.4-rc7:

  write 1048576; close ENOSPC
  write 1048576; futimens ENOSPC; close 0
  write 1048576; fchmod ENOSPC; close 0
  write 1048576; fsync ENOSPC; close 0

With v2 applied:

  write 1048576; close ENOSPC
  write 1048576; futimens ENOSPC; close ENOSPC
  write 1048576; fchmod ENOSPC; close ENOSPC
  write 1048576; fsync ENOSPC; close 0

This is an exact match to the table in your first report: the
futimens and fchmod lines change from "close 0" to "close ENOSPC",
and the fsync line, which was never affected, is unchanged.

To make sure this was actually testing what it claims to, and not
just passing regardless, I tried a mutant of the patch that calls
filemap_check_wb_err() but drops its return value instead of folding
it into err:

  if (file->f_mode & FMODE_WRITE)
  	filemap_check_wb_err(file->f_mapping, READ_ONCE(file->f_wb_err));

That builds fine but reads back exactly like the unpatched kernel,
"close 0" on both futimens and fchmod, confirming the test is
sensitive to the patch actually using the errseq result, not just to
a patch being present.

It builds with W=1 and no warnings, and checkpatch.pl --strict on the
diff reports no errors, warnings or checks.

I did not test copy_file_range() or fallocate(PUNCH_HOLE/ZERO_RANGE),
which the commit message also says this covers; this only verifies
the setattr path (futimens/fchmod) and that fsync is unaffected.

The test setup was prepared with the help of Claude, an AI coding
assistant. I read the patch, built it, and ran every test myself.

Tested-by: David Fisk <lord.xidious@gmail.com>

--0000000000009a08b00663100397
Content-Type: text/plain; charset="US-ASCII"; name="0005-reply-fuse-errseq-tested-by.txt"
Content-Disposition: attachment; 
	filename="0005-reply-fuse-errseq-tested-by.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: a75769f516a125a3_0.1

PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PQpUSElTIElTIEVNQUlMIE5VTUJFUiA1IE9GIDUuClNFTkQgVE86IGt1cmF0aDAzMDdA
aWNsb3VkLmNvbQpDQzogbWlrbG9zQHN6ZXJlZGkuaHUsIGpvYW5uZWxrb29uZ0BnbWFpbC5jb20s
IGpsYXl0b25Aa2VybmVsLm9yZywgZnVzZS1kZXZlbEBsaXN0cy5saW51eC5kZXYsIHJlZ3Jlc3Np
b25zQGxpc3RzLmxpbnV4LmRldiwgbGludXgta2VybmVsQHZnZXIua2VybmVsLm9yZywgZXJpY3l1
bmxpbmNoaWFuZ0BnbWFpbC5jb20KU1VCSkVDVCBMSU5FIChjb3B5IGV4YWN0bHkpOiBSZTogW1BB
VENIIHYyXSBmdXNlOiBjaGVjayB0aGUgZmlsZSdzIGVycnNlcSBjdXJzb3IgaW4gZnVzZV9mbHVz
aCgpCj09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT0KRVZFUllUSElORyBCRVRXRUVOIFRIRSBUV08gTElORVMgQkVMT1cgSVMgVEhF
IEVNQUlMIEJPRFkuCkNPUFkgQUxMIE9GIElULCBFWEFDVExZIEFTIElTLgpETyBOT1QgQ0hBTkdF
LCBTVU1NQVJJWkUsIE9SIFJFRk9STUFUIEFOWSBPRiBJVC4KLS0tLS0tLS0tLS0tLS0tLS0gQk9E
WSBTVEFSVCAoY29weSBmcm9tIGhlcmUpIC0tLS0tLS0tLS0tLS0tLS0tCkhpIFl1eGlhbmcsCgpJ
IHRlc3RlZCB2MiBhZ2FpbnN0IHY3LjQtcmM3LgoKU2V0dXA6IGZ1c2Utb3ZlcmxheWZzIDEuMTMt
MSAoc2FtZSBwYWNrYWdlIEVyaWMgdXNlZCksIGEgdG1wZnMgYmFja2luZwpkaXJlY3Rvcnkgc2l6
ZWQgc28gYSAxIE1pQiB3cml0ZSBmaWxscyBpdCB3aXRoIGFib3V0IDQgS0IgdG8gc3BhcmUsCnRo
ZW4geW91ciBjYWxscy5weSBmcm9tIHRoZSBmaXJzdCByZXBvcnQ6IHdyaXRlIDEgTWlCLCB0aGVu
IG9uZSBvZgpmdXRpbWVucy9mY2htb2QvZnN5bmMsIHRoZW4gY2xvc2UsIGFuZCBwcmludCB3aGF0
IGVhY2ggY2FsbCByZXR1cm5lZC4KClVucGF0Y2hlZCB2Ny40LXJjNzoKCiAgd3JpdGUgMTA0ODU3
NjsgY2xvc2UgRU5PU1BDCiAgd3JpdGUgMTA0ODU3NjsgZnV0aW1lbnMgRU5PU1BDOyBjbG9zZSAw
CiAgd3JpdGUgMTA0ODU3NjsgZmNobW9kIEVOT1NQQzsgY2xvc2UgMAogIHdyaXRlIDEwNDg1NzY7
IGZzeW5jIEVOT1NQQzsgY2xvc2UgMAoKV2l0aCB2MiBhcHBsaWVkOgoKICB3cml0ZSAxMDQ4NTc2
OyBjbG9zZSBFTk9TUEMKICB3cml0ZSAxMDQ4NTc2OyBmdXRpbWVucyBFTk9TUEM7IGNsb3NlIEVO
T1NQQwogIHdyaXRlIDEwNDg1NzY7IGZjaG1vZCBFTk9TUEM7IGNsb3NlIEVOT1NQQwogIHdyaXRl
IDEwNDg1NzY7IGZzeW5jIEVOT1NQQzsgY2xvc2UgMAoKVGhpcyBpcyBhbiBleGFjdCBtYXRjaCB0
byB0aGUgdGFibGUgaW4geW91ciBmaXJzdCByZXBvcnQ6IHRoZQpmdXRpbWVucyBhbmQgZmNobW9k
IGxpbmVzIGNoYW5nZSBmcm9tICJjbG9zZSAwIiB0byAiY2xvc2UgRU5PU1BDIiwKYW5kIHRoZSBm
c3luYyBsaW5lLCB3aGljaCB3YXMgbmV2ZXIgYWZmZWN0ZWQsIGlzIHVuY2hhbmdlZC4KClRvIG1h
a2Ugc3VyZSB0aGlzIHdhcyBhY3R1YWxseSB0ZXN0aW5nIHdoYXQgaXQgY2xhaW1zIHRvLCBhbmQg
bm90Cmp1c3QgcGFzc2luZyByZWdhcmRsZXNzLCBJIHRyaWVkIGEgbXV0YW50IG9mIHRoZSBwYXRj
aCB0aGF0IGNhbGxzCmZpbGVtYXBfY2hlY2tfd2JfZXJyKCkgYnV0IGRyb3BzIGl0cyByZXR1cm4g
dmFsdWUgaW5zdGVhZCBvZiBmb2xkaW5nCml0IGludG8gZXJyOgoKICBpZiAoZmlsZS0+Zl9tb2Rl
ICYgRk1PREVfV1JJVEUpCiAgCWZpbGVtYXBfY2hlY2tfd2JfZXJyKGZpbGUtPmZfbWFwcGluZywg
UkVBRF9PTkNFKGZpbGUtPmZfd2JfZXJyKSk7CgpUaGF0IGJ1aWxkcyBmaW5lIGJ1dCByZWFkcyBi
YWNrIGV4YWN0bHkgbGlrZSB0aGUgdW5wYXRjaGVkIGtlcm5lbCwKImNsb3NlIDAiIG9uIGJvdGgg
ZnV0aW1lbnMgYW5kIGZjaG1vZCwgY29uZmlybWluZyB0aGUgdGVzdCBpcwpzZW5zaXRpdmUgdG8g
dGhlIHBhdGNoIGFjdHVhbGx5IHVzaW5nIHRoZSBlcnJzZXEgcmVzdWx0LCBub3QganVzdCB0bwph
IHBhdGNoIGJlaW5nIHByZXNlbnQuCgpJdCBidWlsZHMgd2l0aCBXPTEgYW5kIG5vIHdhcm5pbmdz
LCBhbmQgY2hlY2twYXRjaC5wbCAtLXN0cmljdCBvbiB0aGUKZGlmZiByZXBvcnRzIG5vIGVycm9y
cywgd2FybmluZ3Mgb3IgY2hlY2tzLgoKSSBkaWQgbm90IHRlc3QgY29weV9maWxlX3JhbmdlKCkg
b3IgZmFsbG9jYXRlKFBVTkNIX0hPTEUvWkVST19SQU5HRSksCndoaWNoIHRoZSBjb21taXQgbWVz
c2FnZSBhbHNvIHNheXMgdGhpcyBjb3ZlcnM7IHRoaXMgb25seSB2ZXJpZmllcwp0aGUgc2V0YXR0
ciBwYXRoIChmdXRpbWVucy9mY2htb2QpIGFuZCB0aGF0IGZzeW5jIGlzIHVuYWZmZWN0ZWQuCgpU
aGUgdGVzdCBzZXR1cCB3YXMgcHJlcGFyZWQgd2l0aCB0aGUgaGVscCBvZiBDbGF1ZGUsIGFuIEFJ
IGNvZGluZwphc3Npc3RhbnQuIEkgcmVhZCB0aGUgcGF0Y2gsIGJ1aWx0IGl0LCBhbmQgcmFuIGV2
ZXJ5IHRlc3QgbXlzZWxmLgoKVGVzdGVkLWJ5OiBEYXZpZCBGaXNrIDxsb3JkLnhpZGlvdXNAZ21h
aWwuY29tPgotLS0tLS0tLS0tLS0tLS0tLSBCT0RZIEVORCAoY29weSB0byBoZXJlKSAtLS0tLS0t
LS0tLS0tLS0tLQo=
--0000000000009a08b00663100397--
