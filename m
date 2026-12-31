Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728083;
	b=yGevkGNtb64Bbv3IY9Vmhx+Rr5sqchhv7g3H6Jyr/U0zxZBn8IU2j1U1qas8nhr0sCbA
	 qRG8LYzRso8cnJJ+HNOR87kwrv6EypbrewUVq3ZUvFr8x6hgFX084yCrL57XLEmrJvc/P
	 e0JG+bTks1SPrGvFQMeMtY3TMffzpRfbRQ2jNlQnzOB92A2HtXw/diokpj39kd7G/h/bn
	 wtFBd55AVXUgmRYC+LvcxKj2HvjIZUeJcH9YuAiUFFgKpt52wIqYLuK2sfAgkCZQYMcav
	 FrrTyYBhFpKDW2UpNEQDtxcU7pm0bQ7KF4iURwBl0wD7sLfGZEAKGCLF0DYaL2zokTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Content-Type:MIME-Version:From:To:Subject:Date;
	bh=bmGZAt8Whk6Zki7EAN9B41nuamk3RgP/vnk3b9F8p5s=;
	b=YxW5sqDNEgOJLHUNCScBhNxfQvh/JTGVOC7AUWb/TWO1mAJHcEHrVY1wAVzxuPUQ7XHy
	 ZxlyEm+NV0zlNCOuAQTR7ZMO25D+ARrwHjgMCRNfVVdpphnmkU8BHow6mIzJk6z1h7t2y
	 7ORJGKAadmlyy0TXAbQmZhKoJoEKYPewGbiCxSJ+sDhNbMbHcytY9Jl/wSJGOipqtog3b
	 AagaGlrZG7nZ+QybSk63ZCBJ944bi2ybKhTEhKmr23SvuoZJMRDFcD8P2weL4caaq97rp
	 ywxtOdaGNCXsR7xFUsV8igg1PEREQtfGiWGhJRr423QhcLRbV2ME6UpWK+CR3ba1h2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5KvwWFv;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430C6606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 430C6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5KvwWFv
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f7470ce351so75450365ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728083; x=1799332883; darn=vger.kernel.org;
        h=date:subject:to:from:mime-version:content-type:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bmGZAt8Whk6Zki7EAN9B41nuamk3RgP/vnk3b9F8p5s=;
        b=F5KvwWFvKMhw3onUFA0LTtND11qZ3AxZasvRypJKy4qIAXoSl1xwz53o3HjgvB3UKi
         CmqA7TY8n3W69QjkO1KHJStAqgdhmYnt/3qydJY/Nr8vnUzMZd0oj5oru/vGuZ87mfCf
         b0y/oO9q09i4bOOqFNaR6L90eNeBYi9lunFFnQ90wvNdQbgPfTEPAvGHpedhSmqbgfft
         RgxjguWHzmh4e0ltWF49zsLyACIiWGPf/cwFRtj4tNlq/JuUXfhZiGjm/Sf2a1Hlc0kG
         62H4cfgpuKN1cfmYVZlQfmEeBSPiL+L+GWt6pkaFVLnRFA1XG4P+nz/h1JMa4oJSgUoJ
         nErQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728083; x=1799332883;
        h=date:subject:to:from:mime-version:content-type:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bmGZAt8Whk6Zki7EAN9B41nuamk3RgP/vnk3b9F8p5s=;
        b=rR8kVbJjv4AF8z2Fo1mZJtGtpUigkYraUnnZXHZuzJR8KZd5eByu1cb1PwOzeZ/0Ee
         X5Tt7z2nh/4nFIXlr9hdakkPgQRkMTkSZSkxQHIL54ATSBaVpBCjxumD2ltJ/iMqoX1c
         WrdTF6wUKSyqsF7gYUaD0J7tXgq3x04Xa8RTh3jxLge1XgzRuUtnM6tlffYnJ4JxOtts
         PusRflqXdvm3KohNlc+Y+z+8Di+7Y0QnYaNTSk4uo4r6is5DDuZxiftsgcgwRhAn0Jc1
         dy+1LqwsNOJDxIa8MZyqUgrunk4AamhH81QHBqHAh0DUJoWWFwiZclctM5RJf2aweY2e
         QTvA==
X-Forwarded-Encrypted: i=1; AL+hErGrC7xfsJn/vEZEZV3cZHqbL0HzFa82udaXoLH68SKKr28uaaEPzCvWG7pF/7R/H9Vf7bGESF0jUFmszc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeiidWVCxKpRbyDNMbrM4Mjeau8X4A3zGFgbPmZrQ3HisZDHTE
	klkjPejWrNShu+NSN00QFLCqRi/dEIDCim5Tvqbb8+dI4YUDXIu/6zlo
X-Gm-Gg: AZFdTZdkZJmwNlcSkgofxI1/8QC0hcKKVz/gsz9YtPAcjOgPcNy3THPkn1vyyHpAnIO
	zuT8EtmybxROJYdIPbMAfmHruY4UDRO/EpV9s27YDzEC3Ovd3dT945Wh3CLpDJW5OdrXVYANIF8
	eT4vKZBEG5smyHQJ6NDbAExnITPTnUKTosLLZFH53NsoZCqHRwSQco+QCpT5But3al3DRuB9qbu
	iGjYPo89KGmFspqjdps0oM+csAxOu/h1mERnMSl5hsYB+9ir6fus0q2MND0NdUQ5D2aePih6i3o
	OBw8kmaS0YGUNQUUWOtkOnvL5iH1AsHbMy6Ppl9IHw23DcFXzYML96XXpwANYj6SMAmP+lLKGic
	EhBnNJPJRB8wlA6xSt5nc1C1WmSng7VKMqDi5J9rND4vjMOwfmWzK9fbB3HTMf9cxsXl806G9cA
	jVSjAR8P+Wkq5AHGqVPrqSUEm5U/e60/bsiEaOwsdA5sytYQH0sklOcoy9HIaoFVySi586EMs3R
	7Q/4FqMRiHCPqZzJmknx4hRbpa04DXuFOGYbQhn5dVTU+MX7A5VbDCzv6VQgb1zb0Jan7PMsq2l
	62NDcCoGdagUKXnm2jd12Zs7PB2VvcJFHts7GjRJk8gQQvQB3ynBHb93VYo=
X-Received: by 2002:a17:902:ce92:b0:2f5:2098:9994 with SMTP id d9443c01a7336-2f77233b18dmr274651915ad.24.1798728082556;
        Thu, 31 Dec 2026 06:41:22 -0800 (PST)
Received: from [127.0.1.1] ([2409:8a00:2450:73b0:a6ba:70ff:fec4:ab5d])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c6e22920sm134596205ad.22.2026.12.31.06.41.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:41:22 -0800 (PST)
Message-ID: <6b366992.afee3263.5784d.7508@mx.google.com>
Content-Type: multipart/mixed; boundary="===============1203722391358978392=="
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: dontbalabala@gmail.com
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>,
 ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] ntfs: refuse to set REPARSE_POINT via system.ntfs_attrib
Date: Thu, 31 Dec 2026 22:41:19 +0800

--===============1203722391358978392==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64

RnJvbTogTWluZ2h1aS5RaSA8ZG9udGJhbGFiYWxhQGdtYWlsLmNvbT4KU3ViamVjdDogW1BBVENI
XSBudGZzOiByZWZ1c2UgdG8gc2V0IFJFUEFSU0VfUE9JTlQgdmlhIHN5c3RlbS5udGZzX2F0dHJp
YgoKbnRmc19zZXR4YXR0cigpIGNvcGllcyBldmVyeSBiaXQgb2YgdGhlIDQtYnl0ZSBzeXN0ZW0u
bnRmc19hdHRyaWIgdmFsdWUKaW50byBuaS0+ZmxhZ3MuICBUaGUgb25seSBndWFyZCwgbnRmc192
YWxpZGF0ZV9mYXR0cigpLCBwcm90ZWN0cyB0aGUKU1BBUlNFX0ZJTEUgYW5kIFJFUEFSU0VfUE9J
TlQgYml0cyBvZiBXT0YtY29tcHJlc3NlZCBmaWxlczsgZm9yIGV2ZXJ5Cm90aGVyIGlub2RlIGFu
eSB2YWx1ZSBpcyBhY2NlcHRlZCwgd2hldGhlciBvciBub3QgdGhlIGRyaXZlciBjYW4gaG9ub3Vy
Cml0LgoKRklMRV9BVFRSSUJVVEVfUkVQQVJTRV9QT0lOVCBpcyB0aGUgb25lIGJpdCB0aGF0IG1h
a2VzIHRoZSBpbm9kZQp1bnVzYWJsZTogdGhlIHhhdHRyIGNhbm5vdCBjcmVhdGUgYSAkUkVQQVJT
RV9QT0lOVCBhdHRyaWJ1dGUsIHNvIG9uY2UKdGhlIGJpdCBpcyBzZXQgd2l0aG91dCBvbmUsIG50
ZnNfcmVhZF9sb2NrZWRfaW5vZGUoKSBjYWxscwpudGZzX3BhcnNlX3JlcGFyc2UoKSwgd2hpY2gg
ZmFpbHMgd2l0aCAtRU5PRU5ULCBhbmQgdGhlIGlub2RlIGlzIG1hcmtlZApiYWQgb24gZXZlcnkg
bGF0ZXIgbW91bnQgKGRtZXNnLCBwcmVmaXhlcyBkcm9wcGVkKToKCiAgICBudGZzX3BhcnNlX3Jl
cGFyc2UoKTogRmFpbGVkIHRvIHJlYWQgcmVwYXJzZSBwb2ludDogLTIuCiAgICBudGZzX3JlYWRf
bG9ja2VkX2lub2RlKCk6IEZhaWxlZCB3aXRoIGVycm9yIGNvZGUgLTIuICBNYXJraW5nIGNvcnJ1
cHQgaW5vZGUgMHgyNCBhcyBiYWQuICBSdW4gY2hrZHNrLgogICAgbnRmc19sb29rdXAoKTogbnRm
c19pZ2V0KDB4MjQpIGZhaWxlZCB3aXRoIGVycm9yIGNvZGUgLTIuCgpUaGUgaW5vZGUgaXMgdGhl
biBnb25lIGZyb20gdGhlIG5hbWVzcGFjZSBmb3IgZXZlcnlib2R5LCBpbmNsdWRpbmcgaXRzCm93
bmVyLCB3aG8gd291bGQgbmVlZCBhIHBhdGggbG9va3VwIHRvIGNsZWFyIHRoZSBmbGFnIGFnYWlu
LiAgTm90aGluZwplbHNlIGlzIHdyb25nIHdpdGggdGhlIGltYWdlLCBhbmQgdGhlIHZvbHVtZSBp
cyBsZWZ0IG1hcmtlZCBkaXJ0eQpiZWNhdXNlIHRoZSBmYWlsZWQgbG9va3VwcyBzdGlsbCB3cml0
ZSB0byBpdC4gIEFwcGxpZWQgdG8gYSBkaXJlY3RvcnksCnRoZSB3aG9sZSBzdWJ0cmVlIGRpc2Fw
cGVhcnMuCgpTZXR0aW5nIHRoZSBmbGFnIG5lZWRzIG5vIHByaXZpbGVnZSBiZXlvbmQgYmVpbmcg
YWxsb3dlZCB0byBzZXQgYW4geGF0dHIKb24gdGhlIGlub2RlOiB0aGUgd3JpdGUgcmV0dXJucyBz
dWNjZXNzIGFuZCBoYXMgbm8gdmlzaWJsZSBlZmZlY3QgdW50aWwKdGhlIG5leHQgbW91bnQsIHNv
IHRoZSBvd25lciBvZiBhIGZpbGUgb3IgZGlyZWN0b3J5IGNhbiBkbyB0aGlzIGJ5CmFjY2lkZW50
IGFzIHdlbGwgYXMgb24gcHVycG9zZS4gIFNpbmNlIGNvbW1pdCAzZGY2YWNlMGJmZTAgKCJudGZz
OgpyZXF1aXJlIG93bmVyc2hpcCBmb3Igc3lzdGVtIHhhdHRyIGNoYW5nZXMiKSBvbmx5IHRoZSBv
d25lciBjYW4gcmVhY2gKdGhlIGhhbmRsZXI7IGJlZm9yZSB0aGF0IGNvbW1pdCBhbnkgdXNlciBj
b3VsZCBkbyB0aGlzIHRvIGFueSBpbm9kZSBvZgp0aGUgdm9sdW1lLgoKUmVmdXNlIHRoZSBjaGFu
Z2UgaW5zdGVhZDogc2V0dGluZyBGSUxFX0FUVFJJQlVURV9SRVBBUlNFX1BPSU5UIG9uIGFuCmlu
b2RlIHRoYXQgZG9lcyBub3QgaGF2ZSBpdCBhbHJlYWR5IGZhaWxzIHdpdGggLUVJTlZBTC4gIENs
ZWFyaW5nIHRoZQpiaXQgb24gYW4gaW5vZGUgdGhhdCBoYXMgaXQgc3RheXMgYWxsb3dlZCwgc28g
YW4gaW5vZGUgd2l0aCBhIHJlYWwKcmVwYXJzZSBwb2ludCBjYW4gc3RpbGwgYmUgdHVybmVkIGJh
Y2sgaW50byBhIHBsYWluIG9uZS4KClJlcHJvZHVjZXIgKHY3LjQtcmM3LCB1bnByaXZpbGVnZWQg
dXNlciAxMDAwIG9uIGl0cyBvd24gZmlsZXM7Cm50ZnNfc2V0eGF0dHIoKSdzIGhhbmRsaW5nIG9m
IHN5c3RlbS5udGZzX2F0dHJpYiBpcyB1bmNoYW5nZWQgb24gdG9kYXkncwptYWlubGluZSBhbmQg
bnRmcy1uZXh0IGFwYXJ0IGZyb20gdGhlIG93bmVyc2hpcCBjaGVjayk6CgogICMgbWtkaXIgRDsg
Y2hvd24gMTAwMCBEICAgICh0aGVuIGFzIHVzZXIgMTAwMCkKICBta2RpciBEL3N1YjsgZWNobyBo
ZWxsbyA+IEQvZwogICMgbGl0dGxlLWVuZGlhbiB2YWx1ZXM6IDB4MTAgRElSRUNUT1JZLCAweDIw
IEFSQ0hJVkUsIDB4NDAwIFJFUEFSU0VfUE9JTlQKICBzZXRmYXR0ciAtbiBzeXN0ZW0ubnRmc19h
dHRyaWIgLXYgMHgxMDA0MDAwMCBEL3N1YgogIHNldGZhdHRyIC1uIHN5c3RlbS5udGZzX2F0dHJp
YiAtdiAweDIwMDQwMDAwIEQvZwogIGxzIEQvc3ViIEQvZyAgICAgICAgICAgICAgICAjIHN0aWxs
IHRoZXJlCiAgIyB1bW91bnQgYW5kIG1vdW50IGFnYWluOiBib3RoIGdvbmUsIGRtZXNnIGFzIHF1
b3RlZCBhYm92ZQoKQUkgYXNzaXN0YW5jZTogdGhpcyBidWcgd2FzIGZvdW5kIGJ5IGFuIEFJIGNv
ZGluZyBhc3Npc3RhbnQgKEdMTSA1LjQgbW9kZWwpCmF1ZGl0aW5nIGZzL250ZnMvZWEuYzsgdGhl
IHJlcHJvZHVjZXIgd2FzIHJ1biBhbmQgdGhlIGZpeCB3YXMgYnVpbHQgYW5kCmJvb3QtdGVzdGVk
IGluIFFFTVUgd2l0aCBLQVNBTiBieSB0aGUgc2FtZSB0b29scy4gVGhlIGZpeCB3YXMgdmVyaWZp
ZWQgd2l0aAp0aGUgcmVwcm9kdWNlciBvbiB2Ny40LXJjNzsgdGhlIGNvZGUgcGF0aHMgYXJlIHVu
Y2hhbmdlZCBvbiBjdXJyZW50Cm1haW5saW5lIGFuZCBudGZzLW5leHQgYXBhcnQgZnJvbSB0aGUg
b3duZXJzaGlwIGNoZWNrLgoKRml4ZXM6IGZjMDUzZjA1Y2EyOCAoIm50ZnM6IGFkZCByZXBhcnNl
IGFuZCBlYSBvcGVyYXRpb25zIikKU2lnbmVkLW9mZi1ieTogTWluZ2h1aS5RaSA8ZG9udGJhbGFi
YWxhQGdtYWlsLmNvbT4KLS0tCiBmcy9udGZzL2VhLmMgfCAxMSArKysrKysrKysrKwogMSBmaWxl
IGNoYW5nZWQsIDExIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9mcy9udGZzL2VhLmMgYi9m
cy9udGZzL2VhLmMKaW5kZXggNjgzOTdiMi4uMTZiNWY2NiAxMDA2NDQKLS0tIGEvZnMvbnRmcy9l
YS5jCisrKyBiL2ZzL250ZnMvZWEuYwpAQCAtODk4LDYgKzg5OCwxNyBAQCBzdGF0aWMgaW50IG50
ZnNfdmFsaWRhdGVfZmF0dHIoc3RydWN0IG50ZnNfaW5vZGUgKm5pLCBfX2xlMzIgZmF0dHIpCiAJ
aWYgKE5Jbm9Xb2ZDb21wcmVzc2VkKG5pKSAmJiAoKG5pLT5mbGFncyBeIGZhdHRyKSAmIHdvZl9m
bGFncykpCiAJCXJldHVybiAtRVBFUk07CiAKKwkvKgorCSAqIFRoZSBkcml2ZXIgY2Fubm90IGNy
ZWF0ZSBhICRSRVBBUlNFX1BPSU5UIGF0dHJpYnV0ZSwgc28gdGhlIGZsYWcgY2FuCisJICogb25s
eSBiZSBzZXQgb24gYW4gaW5vZGUgdGhhdCBhbHJlYWR5IGlzIGEgcmVwYXJzZSBwb2ludC4gIFdp
dGhvdXQgdGhlCisJICogYXR0cmlidXRlIG50ZnNfcmVhZF9sb2NrZWRfaW5vZGUoKSB0cmVhdHMg
dGhlIGlub2RlIGFzIGNvcnJ1cHQgYW5kCisJICogZXZlcnkgbG9va3VwIG9mIGl0IGZhaWxzIHdp
dGggLUVOT0VOVCBmcm9tIHRoZSBuZXh0IG1vdW50IG9uLAorCSAqIGluY2x1ZGluZyB0aGUgbG9v
a3VwIG5lZWRlZCB0byBjbGVhciB0aGUgZmxhZyBhZ2Fpbi4KKwkgKi8KKwlpZiAoKGZhdHRyICYg
RklMRV9BVFRSX1JFUEFSU0VfUE9JTlQpICYmCisJICAgICEobmktPmZsYWdzICYgRklMRV9BVFRS
X1JFUEFSU0VfUE9JTlQpKQorCQlyZXR1cm4gLUVJTlZBTDsKKwogCXJldHVybiAwOwogfQogCi0t
IApNaW5naHVpLlFpCg==

--===============1203722391358978392==--
