Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180787;
	b=icld0M1RPJSDBENoO6vpSVDIUPKqdu2zB4+yoA9xBpmZOfDxis8bFs+pICrD2nIDaJ2O
	 oOWz2OUMbD3R6a9ppn8kU+QESWIshArin06PSyLIpWZ8w8JlxCPPOL5xIu2ZtiQ4wzVI6
	 DFaDrcYLMzWwfLhfId4rT1N7LQSpxGAvWlsJpUXREFUBxzW3dy8X+5+duvplpljtyjJIM
	 Kp0+IcES/L3EynAa6yrTfyokRYRaraoblCh9uni4h4md/XkWJPWTMwtNNKTIb8FPKthAT
	 henbmtggHEYnI/X/753h/IUkaueeNId98uSm5hLnaI4nswh51tIekkwL++dvfSXeDKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180787;
	h=DMARC-Filter:DKIM-Signature:Received:Content-Type:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=xlxi7IAIt/gpvM1niwjMqtUKncpEl6cVBBP8G66uFd0=;
	b=VRzoHRF/ItvUT7pWE0yIlniw03ADqaZkMXRcUNsuGiwj5XBbOSW+GvV+Q2pA82vWhuPi
	 sCap4/HE0z1b8XqjDJUuBr6j4V00bLLICretNH+fWNiHBImYDGVusshROTdYYtLJUMDvs
	 6rRGKj4UEX6D88cwuudfTr/r1FpXW+vEOEs51GLb2/C7Xrt0K3QQU/RkeUD6vkAkDuqbZ
	 9c6opw9bHev6opf/CibZ533jDKINAqOppqGDAip6Yq6sAW/L3ErQ3FQcjGi6UqUq4TqYO
	 QmEi02v4IeE7TNqeRtu/AOncCSYbcS0FcQ91WvW13cnlh7lDHzEulbDWgqumzt3jPBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KR6ST9qZ;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532F5606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 532F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KR6ST9qZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Content-Type:Message-ID:Date:MIME-Version:To:From:
	Subject; bh=xlxi7IAIt/gpvM1niwjMqtUKncpEl6cVBBP8G66uFd0=; b=KR6S
	T9qZeF6gSPnF+4FdgLWKCoHy1DbTqqZIm2Y/E5ExOpFEjftLKeusgGTNBgN+dImr
	ATmvaHc5SP/iVn0FHkDNKJ7vr9+rE/t6bqOFclGQV3X2agErxZzhkx0VinexQPwz
	63WEJkVLvgoKffqMN3kGKxTWTUT+VrrudarrqHo=
Received: from [IPV6:240e:342:53:c210:c83:9aaf:74f6:6] (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3t9ociw9r3eqhMg--.7512S2;
	Wed, 02 Dec 2026 11:06:04 +0800 (CST)
Content-Type: multipart/mixed; boundary="------------G20u0hw0FmwBa9ULu7JbdsVo"
Message-ID: <58d68e69-bd98-4663-a53f-a52f8a7863dd@163.com>
Date: Wed, 2 Dec 2026 11:06:04 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: alexander.shishkin@linux.intel.com, corbet@lwn.net
Cc: linux-kernel@vger.kernel.org
From: Zongqi Liu <13343032355@163.com>
Subject: [PATCH v2] Documentation: fix typo in sysfs-bus-intel_th-devices-gth
X-CM-TRANSID:_____wD3t9ociw9r3eqhMg--.7512S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUO9aBUUUUU
X-CM-SenderInfo: jprtjkqtqtjjivv6il2tof0z/xtbC8RyInWsPixwF6wAA3l

This is a multi-part message in MIME format.
--------------G20u0hw0FmwBa9ULu7JbdsVo
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alexander, Jonathan,

This is v2 of the patch. I added a commit description as suggested by 
checkpatch.pl.

This patch fixes the typo.

Thanks,

Zongqi Liu


--------------G20u0hw0FmwBa9ULu7JbdsVo
Content-Type: text/x-patch; charset=UTF-8;
 name="v2-0001-Documentation-fix-typo-in-sysfs-bus-intel_th-devi.patch"
Content-Disposition: attachment;
 filename*0="v2-0001-Documentation-fix-typo-in-sysfs-bus-intel_th-devi.pa";
 filename*1="tch"
Content-Transfer-Encoding: base64

RnJvbSAwMTlmNmUyZDg0YzE5MWYyMDQxOGJiMzE2NTZmOWNiMjlhZDM5Mjg2IE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBab25ncWkgTGl1IDwxMzM0MzAzMjM1NUAxNjMuY29t
PgpEYXRlOiBXZWQsIDIgRGVjIDIwMjYgMTA6NDE6MTAgKzA4MDAKU3ViamVjdDogW1BBVENI
IHYyXSBEb2N1bWVudGF0aW9uOiBmaXggdHlwbyBpbiBzeXNmcy1idXMtaW50ZWxfdGgtZGV2
aWNlcy1ndGgKCkNvcnJlY3QgdGhlIHNwZWxsaW5nIG9mICJtYWludGVuYW5jZSIgaW4gdGhl
IGRlc2NyaXB0aW9uIG9mIHRoZQpTVFAgc3luYyBwYWNrZXQgZnJlcXVlbmN5LgoKU2lnbmVk
LW9mZi1ieTogWm9uZ3FpIExpdSA8MTMzNDMwMzIzNTVAMTYzLmNvbT4KLS0tCiBEb2N1bWVu
dGF0aW9uL0FCSS90ZXN0aW5nL3N5c2ZzLWJ1cy1pbnRlbF90aC1kZXZpY2VzLWd0aCB8IDIg
Ky0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlm
ZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vQUJJL3Rlc3Rpbmcvc3lzZnMtYnVzLWludGVsX3Ro
LWRldmljZXMtZ3RoIGIvRG9jdW1lbnRhdGlvbi9BQkkvdGVzdGluZy9zeXNmcy1idXMtaW50
ZWxfdGgtZGV2aWNlcy1ndGgKaW5kZXggYjdiMjI3OGZlMDQyLi5jNTAzN2NlYjA2NTggMTAw
NjQ0Ci0tLSBhL0RvY3VtZW50YXRpb24vQUJJL3Rlc3Rpbmcvc3lzZnMtYnVzLWludGVsX3Ro
LWRldmljZXMtZ3RoCisrKyBiL0RvY3VtZW50YXRpb24vQUJJL3Rlc3Rpbmcvc3lzZnMtYnVz
LWludGVsX3RoLWRldmljZXMtZ3RoCkBAIC00OSw0ICs0OSw0IEBAIERhdGU6CQlKdW5lIDIw
MTUKIEtlcm5lbFZlcnNpb246CTQuMwogQ29udGFjdDoJQWxleGFuZGVyIFNoaXNoa2luIDxh
bGV4YW5kZXIuc2hpc2hraW5AbGludXguaW50ZWwuY29tPgogRGVzY3JpcHRpb246CShSVykg
U1RQIHN5bmMgcGFja2V0IGZyZXF1ZW5jeSBmb3IgdGhlIHBvcnQuIFNwZWNpZmllcyB0aGUK
LQkJbnVtYmVyIG9mIGNsb2NrcyBiZXR3ZWVuIG1haW5lbmFuY2UgcGFja2V0cy4KKwkJbnVt
YmVyIG9mIGNsb2NrcyBiZXR3ZWVuIG1haW50ZW5hbmNlIHBhY2tldHMuCi0tIAoyLjU2LjEK
Cg==

--------------G20u0hw0FmwBa9ULu7JbdsVo--

