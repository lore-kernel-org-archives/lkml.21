Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273413;
	b=veOc2geKfbiUN6xWP4TVm3eJWUmBBN4+KKr2pUKLRTsFM9V9HLg1BZseeIOy4+DWTqL/
	 YxO90RlNjBmmYUMeibX7uJFiXWWYMToA7SMU3fTDSuEUOQpSL4d+N7PwA8TL4zKd89rCA
	 EpcLh2paGxS7J3a35n5n0H3aVC/BpPucgU4foT0YQVXL0TuD/WYAvtGkdgwXLtu4e7/gy
	 H+EJTTOYVxuWJB433k20QSYOllExKW5FRTFrDSQEeMbRvKgbO1CXpf5mQ0HgySenxve5F
	 3UQNQ3kRUYa4SbqDhzF6B0G9xXvU9Hd+33i5jrnYjpV9CvcbUzOgM5SQsTOj62Qs6Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 X-Attachment-Id;
	bh=A3OpADTMnY77EByLl4GHE30epA5vXq5vfU4tbqFVuS0=;
	b=YcuaF4N/j9+z/p3SpPdQ9ei7t+4/GeOgWB2ETmpyLxXaEfOWRf2AvJ7+/3eSWdY9DSI/
	 KE77Xvkv+6dWs5gqHu2WSRi2DGaRj+9se5f2vlb+lrNZM60vN+Mxr341WWB3t5pkoonjQ
	 0an9bwrt2+3N6Fn4c32qVurPDojNdG36od7CEeRpuEhN6hbinNCFtH+VgqIxTXqHkZwNm
	 kiUVLH6oQxIk5g/xDSMt8+bkCO9DPI9Xk1z0DGIp4cjeX7VZrrGkJf6zQut+9ycIyeCVJ
	 r5ps2UFvZu5riHkB6iCwBiGpUd4deChvX8XOoNN520HESnRRbf/Eh8XjqJfznOxQBgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ByK3rKpZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60423606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60423606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ByK3rKpZ
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f19b5ddf98so204453e0c.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:36:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273412; cv=none;
        d=google.com; s=arc-20260327;
        b=mypbS8WFu0IEKZxzQG2i+JLExc03mbd8CGynUjyanym+El2K0TO+b/Z6GE2a2hHmfq
         QjuPhfaqJcVj8PwqQ+Ry1r40Jn1Bg65z8Mdeyggnp8QthFXPtDW5I3enQJd1g3JOpNII
         zUB8y32gTdmgxO/on1YCgwLFc/tLENNXNQJfjb99QlPZoBLg+iEWh+r/8fVEudc4sO5V
         +9z1y2BpFInCCnn4iZ32DikpXyalpAK4Q1UprZX342+HHrtlttSvO93AlnYf50jYIOLK
         EPR3OOFG/CpXMkLbaR8ArFgqkVAIkewxEjvP+w9AxnIZ6sRKo+yifBTUSqUdpc51Okor
         J9xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:content-disposition:cc:to:subject
         :message-id:date:from:mime-version:dkim-signature;
        bh=A3OpADTMnY77EByLl4GHE30epA5vXq5vfU4tbqFVuS0=;
        fh=AGQJWCow8GEHDRDmkxM3P7Zh4D7y/qmSfDG2DRGJj2E=;
        b=VTJTtV5ObaVPmDwp6iqIaPIJ15GO1oKUdkV2yubeFMPRthgnNmS3o3EmeU8wxfl/B7
         k7c7zWGZCeOvVo1rWAAMdaf5QVo3+PY0ZWjcxAZc3ADrKVjxbbiD+b6SVbhk3AHoNx0a
         hr0zTlGOKNGwEu+7y3sZFWMsr+1X3V3lJgdZgDwk1lOUK2AySzH3cfRJkkkHHRITPQQL
         tW20t71m03VOp6Z7RQ/4glvvfl418f7lxmSHUPsYvjuQrKl1zxlhcs4vuC8ZhQWv2OhE
         wNfIyl8GcZ7A6UZ3zzKVqxnNiGVnuMBD6dQ0BVy9Y4dUU+wlZQkw5m/Gzs+FkSB4oIis
         NVRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273412; x=1797878212; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type:cc:to
         :subject:message-id:date:from:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A3OpADTMnY77EByLl4GHE30epA5vXq5vfU4tbqFVuS0=;
        b=ByK3rKpZKraSygJ+Ni9ouDBWJOjHqO3DTKug0xWkLlYgYYiB6yTL506lIoXrnbu8cO
         vSYnUzY9Fq8M50ROe/B2jLuvPUP62itTgMBYn5rE/vXNH0VwXmZRxlRWzl1MogbHv5AX
         OtS+ftgTnHDfi9YWWqHFsywqRvAX6mW3685ivI2DfZGdSnXX7KHnuoBn+gXgNbYjtRik
         Phqk0tt9qd+EHFwmakRV+zdRANvDZKuMtFVkX4TVYXB3R+vLcRZ6m/jSVFDRRklpSDRx
         jED4lMyOTmK9FYl9tK2hGfdBLxmPcNwnaIR03IrlcEtXTV30aCN5Y/P4S5641prgYalq
         WdsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273412; x=1797878212;
        h=content-transfer-encoding:content-disposition:content-type:cc:to
         :subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A3OpADTMnY77EByLl4GHE30epA5vXq5vfU4tbqFVuS0=;
        b=sUDRhoR6VO4nOyypUgnSitX9UZB1R9tinBssAQLv6Olg4qZVdJz5JtTZQE6VKpE4iR
         AQqqGUpVsGyOBB/i2Oupem5Q2y8ZEcSD4WIaXFrjxPXrgyy0ywQZTWNnXio1geytmguT
         WGDrzQ7Vmx22C5GMCU9bn55kontBqIvZ/7SB0AFtn9PZMZyAolU7kKIl7uF2lCXraWc2
         NmEZ8zkHfTfn9CX996P2HW55Ly+VtgTV1fGIJWfdJgE0/Zn8s4ZRvhn+urqfJAT9vrJY
         Dzcj1EfzBZGR8XqUC0h4lyRT1niV4PwpPifidDI3lMt8R4Ocn0pJLh/6pxlulH7zlYx2
         daLA==
X-Forwarded-Encrypted: i=1; AL+hErElELUPrhvRaUt6/c50fqufK7/XVZ6plNoi7R6QkkKxGs1pzAoLf9jTJQjMcgb6dwMFnJleu9+4YHHtETM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtYATzwUAvA/SnLnBIWbW5GqgYJBC6sTK17QnJixKp7hca0fs5
	6dn8so4bRWwAyj9BtmFGqr3I3eOzAatVZi2euD7AewEg08FjrYh2FFEvOkSvhZFP4jCeleKuoeB
	sxzI0qHnte5qVeye23KumZ5T0XX76b+s=
X-Gm-Gg: AZFdTZeGUZf1bBZh24yaoTDzQ2tygGm7VJurgHsGeyi2S+p1vaszxn++uu5VmEIKwaJ
	bdMJOmSrMP1d25pw7AVkkK2t2ceQwS3slfvHZHTOfPidB+hiMoH1DqCMT2iPpf5TPoV4Mt6WhSJ
	MQVPqk4uG1u+wDCBL061aVLZr3gyJXs+gpuG4XDAtxej//xqyOL0gm3Jler0OXhYh6N4CKkAa8Q
	YVDi+eupGpjYOQFBE7CDGFPPrQYNjDfLDlE5iuloIeuO/WRLiqQabB7WgJavu4U9jfEOjVyB2GV
	jwAnemzUGIrwmFciwfRd+y/Osdy5PDScjBOlRUcTLQlrWI3gL8ZbsC1GRj/iW1KFy+rPII6VrJC
	lSZWUAMCXVdjetgyBQmCv//zzYYG+t9FVnnbcmVwta6Gl/T549kiHR/iyXLhWf8LvxvKBGn4Ya0
	nUfmacJGxGK8cq/owda/bnLsYVagqG4/R0syhZmCCPQFAhArQTFmw2eUekjovX8vidIc8KXkGwd
	A==
X-Received: by 2002:ac5:c5aa:0:b0:5f0:45ac:37df with SMTP id
 71dfb90a1353d-5f19ef52a90mr269661e0c.4.1797273412448; Mon, 14 Dec 2026
 10:36:52 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:36:51 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:36:47 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: David <volcmen@gmail.com>
Date: Mon, 14 Dec 2026 10:36:51 -0800
X-Gm-Features: Aa3M54reqSZ5WlHQCSPmr4fEjBheWkwQ5b4O122DrH6NSQYLQ9fcGb9j3VSlegU
Message-ID: <CAP_gZfKz6hLTsYB2r+32i3FYnRcGL+v12-MnfhHjsokRBvnQRA@mail.gmail.com>
Subject: [PATCH v3] Bluetooth: btintel: Avoid completing an exception dump
 without payload
To: linux-bluetooth@vger.kernel.org
Cc: Kiran K <kiran.k@intel.com>, Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/x-patch; charset="utf-8"
Content-Disposition: attachment
Content-Transfer-Encoding: base64
X-Attachment-Id: 6e3f89c6cb409f0f_0

RnJvbTogdm9sY21lbiA8dm9sY21lbkBnbWFpbC5jb20+CgpidGludGVsX2RpYWdub3N0aWNzKCkg
c3RhcnRzIGEgZGV2Y29yZWR1bXAgYmVmb3JlIGNsb25pbmcgdGhlIGV4Y2VwdGlvbgpldmVudC4g
SWYgc2tiX2Nsb25lKCkgZmFpbHMsIGhjaV9kZXZjZF9hcHBlbmQoKSByZXR1cm5zIC1FTk9NRU0u
IFRoZQpkcml2ZXIgaWdub3JlcyB0aGF0IGVycm9yIGFuZCBzdGlsbCBjYWxscyBoY2lfZGV2Y2Rf
Y29tcGxldGUoKS4gSWYgdGhlCmNvbXBsZXRpb24gYWxsb2NhdGlvbiBzdWNjZWVkcywgdGhlIGR1
bXAgd29ya2VyIGNhbiBtYXJrIGEgaGVhZGVyLW9ubHkKZHVtcCBhcyBjb21wbGV0ZS4KCkNsb25l
IHRoZSBldmVudCBiZWZvcmUgc3RhcnRpbmcgYSBkdW1wLiBGcmVlIHRoZSBjbG9uZSBpZiBpbml0
aWFsaXphdGlvbgpmYWlscy4gT25jZSBwYXNzZWQgdG8gaGNpX2RldmNkX2FwcGVuZCgpLCB0aGUg
Y2xvbmUgYmVsb25ncyB0byB0aGUgZHVtcApBUEkgZXZlbiBvbiBmYWlsdXJlLiBSZXF1ZXN0IGFu
IGFib3J0IGlmIGFwcGVuZCBvciBjb21wbGV0aW9uIGZhaWxzLgpUaGUgYWJvcnQgaXMgYmVzdCBl
ZmZvcnQgc2luY2UgaXQgY2FuIGFsc28gZmFpbCB1bmRlciBtZW1vcnkgcHJlc3N1cmUuCktlZXAg
Zm9yd2FyZGluZyB0aGUgb3JpZ2luYWwgZXZlbnQgdG8gdGhlIEJsdWV0b290aCBzdGFjay4KClRl
c3RlZCB0aGUgZHJpdmVyIGZ1bmN0aW9ucyBpbiBhIGd1ZXN0IHdpdGggYSBzeW50aGV0aWMgSW50
ZWwgZXhjZXB0aW9uCmV2ZW50IGFuZCB0aGUgSENJIHF1ZXVlIHdvcmtlcnMgcGF1c2VkLiBXaXRo
IGNsb25lIGZhaWx1cmUgaW5qZWN0ZWQsCnRoZSBvcmlnaW5hbCBkcml2ZXIgcXVldWVkIElOSVQg
YW5kIENPTVBMRVRFIHdpdGhvdXQgYSBwYXlsb2FkLiBUaGUKcGF0Y2hlZCBkcml2ZXIgcXVldWVk
IG5laXRoZXIuIEJvdGggZm9yd2FyZGVkIHRoZSBvcmlnaW5hbCBldmVudC4KVGhlIHN1Y2Nlc3Mg
Y2FzZSBxdWV1ZWQgSU5JVCwgcGF5bG9hZCBhbmQgQ09NUExFVEUgaW4gYm90aCB2ZXJzaW9ucy4K
Ck9wZW5BSSBDb2RleCBhc3Npc3RlZCB3aXRoIHRoZSBhbmFseXNpcywgaW1wbGVtZW50YXRpb24s
IGd1ZXN0IHRlc3QKYW5kIGNvbW1pdCBtZXNzYWdlLgoKRml4ZXM6IGQ1MzU5YTdmNTgzYSAoIkJs
dWV0b290aDogYnRpbnRlbDogRGlyZWN0IGV4Y2VwdGlvbiBldmVudCB0byBibHVldG9vdGggc3Rh
Y2siKQpTaWduZWQtb2ZmLWJ5OiB2b2xjbWVuIDx2b2xjbWVuQGdtYWlsLmNvbT4KLS0tCnYzOiBS
ZXNlbmQgYWZ0ZXIgbGluZSB3cmFwcGluZyBicm9rZSB0aGUgaHVuayBoZWFkZXJzIGluIHYyIG9u
IHRoZQptYWlsaW5nIGxpc3QuIE5vIGNvZGUgY2hhbmdlcy4KCnYyOiBSZXNlbmQgd2l0aCBpbnRh
Y3QgdGFicyBhbmQgbGluZSBicmVha3MgYWZ0ZXIgdGhlIG1haWwgY2xpZW50CndyYXBwZWQgdGhl
IHYxIGRpZmYuIE5vIGNoYW5nZSB0byB0aGUgaW50ZW5kZWQgY29kZS4KCkJhc2VkIG9uIGJsdWV0
b290aC5naXQgYjg4OTc3OTJkNzk1LiBCdWlsdCB0aGUgb3JpZ2luYWwgYW5kIG1vZGlmaWVkCmJ0
aW50ZWwgbW9kdWxlcyBhZ2FpbnN0IEFyY2ggTGludXggNy4zLjctemVuMS0xLXplbiBoZWFkZXJz
LiBUaGUgZ3Vlc3QKcmFuIHRoZSBzYW1lIFplbiBrZXJuZWwgd2l0aCBpdHMgcGFja2FnZWQgQmx1
ZXRvb3RoIGNvcmUuIEEgdGVzdCBtb2R1bGUKY29tcGlsZWQgdGhlIHJlbGV2YW50IGZ1bmN0aW9u
cyBmcm9tIGJvdGggcmV2aXNpb25zLCBpbmplY3RlZCBmYWlsdXJlcwphdCBjYWxsIHNpdGVzIGFu
ZCBjaGVja2VkIHRoZSByZWFsIGR1bXAgYW5kIHJlY2VpdmUgcXVldWVzLiBJbml0aWFsaXphdGlv
biwKYXBwZW5kIGFuZCBjb21wbGV0aW9uIGZhaWx1cmUgY2FzZXMgd2VyZSBhbHNvIGNoZWNrZWQu
IFRoZSB0ZXN0IHN0b3BzCmJlZm9yZSBkdW1wIHByb2Nlc3NpbmcuIE5vIHBoeXNpY2FsIGNvbnRy
b2xsZXIgZmF1bHQgd2FzIGluZHVjZWQuCgpUaGlzIGNhbWUgb3V0IG9mIGEgc2VwYXJhdGUgaW52
ZXN0aWdhdGlvbiBvZiBBWDIxMCBkaXNjb25uZWN0cy4KVGhlcmUgaXMgbm8gZXZpZGVuY2UgdGhh
dCB0aGlzIGVycm9yIGNhdXNlZCB0aGUgZGlzY29ubmVjdHMuCgogZHJpdmVycy9ibHVldG9vdGgv
YnRpbnRlbC5jIHwgMzkgKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLS0tLS0tLQogMSBm
aWxlIGNoYW5nZWQsIDMxIGluc2VydGlvbnMoKyksIDggZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0
IGEvZHJpdmVycy9ibHVldG9vdGgvYnRpbnRlbC5jIGIvZHJpdmVycy9ibHVldG9vdGgvYnRpbnRl
bC5jCmluZGV4IDRjYzUyNzMuLmU0M2NlNTcgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvYmx1ZXRvb3Ro
L2J0aW50ZWwuYworKysgYi9kcml2ZXJzL2JsdWV0b290aC9idGludGVsLmMKQEAgLTQxNjIsOSAr
NDE2MiwzNiBAQAogfQogRVhQT1JUX1NZTUJPTF9HUEwoYnRpbnRlbF9jb25maWd1cmVfc2V0dXAp
OwogCitzdGF0aWMgaW50IGJ0aW50ZWxfZHVtcF9leGNlcHRpb24oc3RydWN0IGhjaV9kZXYgKmhk
ZXYsIHN0cnVjdCBza19idWZmICpza2IpCit7CisJc3RydWN0IHNrX2J1ZmYgKmNsb25lOworCWlu
dCBlcnI7CisKKwkvKiBEbyBub3Qgc3RhcnQgYSBkdW1wIHVubGVzcyB0aGUgZXhjZXB0aW9uIHBh
eWxvYWQgaXMgYXZhaWxhYmxlLiAqLworCWNsb25lID0gc2tiX2Nsb25lKHNrYiwgR0ZQX0FUT01J
Qyk7CisJaWYgKCFjbG9uZSkKKwkJcmV0dXJuIC1FTk9NRU07CisKKwllcnIgPSBoY2lfZGV2Y2Rf
aW5pdChoZGV2LCBza2ItPmxlbik7CisJaWYgKGVycikgeworCQlrZnJlZV9za2IoY2xvbmUpOwor
CQlyZXR1cm4gZXJyOworCX0KKworCS8qIGhjaV9kZXZjZF9hcHBlbmQoKSBjb25zdW1lcyB0aGUg
Y2xvbmUgZXZlbiBvbiBmYWlsdXJlLiAqLworCWVyciA9IGhjaV9kZXZjZF9hcHBlbmQoaGRldiwg
Y2xvbmUpOworCWlmICghZXJyKQorCQllcnIgPSBoY2lfZGV2Y2RfY29tcGxldGUoaGRldik7CisJ
aWYgKGVycikKKwkJaGNpX2RldmNkX2Fib3J0KGhkZXYpOworCisJcmV0dXJuIGVycjsKK30KKwog
c3RhdGljIGludCBidGludGVsX2RpYWdub3N0aWNzKHN0cnVjdCBoY2lfZGV2ICpoZGV2LCBzdHJ1
Y3Qgc2tfYnVmZiAqc2tiKQogewogCXN0cnVjdCBpbnRlbF90bHYgKnRsdiA9ICh2b2lkICopJnNr
Yi0+ZGF0YVs1XTsKKwlpbnQgZXJyOwogCiAJaWYgKHNrYi0+bGVuIDwgNSArIHNpemVvZigqdGx2
KSArIHNpemVvZih0bHYtPnZhbFswXSkpCiAJCWdvdG8gcmVjdl9mcmFtZTsKQEAgLTQxNzgsMTQg
KzQyMDUsMTAgQEAKIAljYXNlIElOVEVMX1RMVl9GQVRBTF9FWENFUFRJT046CiAJY2FzZSBJTlRF
TF9UTFZfREVCVUdfRVhDRVBUSU9OOgogCWNhc2UgSU5URUxfVExWX1RFU1RfRVhDRVBUSU9OOgot
CQkvKiBHZW5lcmF0ZSBkZXZjb3JlZHVtcCBmcm9tIGV4Y2VwdGlvbiAqLwotCQlpZiAoIWhjaV9k
ZXZjZF9pbml0KGhkZXYsIHNrYi0+bGVuKSkgewotCQkJaGNpX2RldmNkX2FwcGVuZChoZGV2LCBz
a2JfY2xvbmUoc2tiLCBHRlBfQVRPTUlDKSk7Ci0JCQloY2lfZGV2Y2RfY29tcGxldGUoaGRldik7
Ci0JCX0gZWxzZSB7Ci0JCQlidF9kZXZfZXJyKGhkZXYsICJGYWlsZWQgdG8gZ2VuZXJhdGUgZGV2
Y29yZWR1bXAiKTsKLQkJfQotCWJyZWFrOworCQllcnIgPSBidGludGVsX2R1bXBfZXhjZXB0aW9u
KGhkZXYsIHNrYik7CisJCWlmIChlcnIpCisJCQlidF9kZXZfZXJyX3JhdGVsaW1pdGVkKGhkZXYs
ICJJbnRlbCBleGNlcHRpb24gZHVtcCBmYWlsZWQgKCVkKSIsIGVycik7CisJCWJyZWFrOwogCWRl
ZmF1bHQ6CiAJCWJ0X2Rldl9lcnIoaGRldiwgIkludmFsaWQgZXhjZXB0aW9uIHR5cGUgJTAyWCIs
IHRsdi0+dmFsWzBdKTsKIAl9Cg==
