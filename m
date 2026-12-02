Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180305;
	b=u815TK6dvaCDwfts+h2C+WH4vmN1Kuw33SSiR4Qy5SK1wKKG+c6ablcWr3dBpDgQx4ZJ
	 0Q2CScd+hy7OGIsaIgOT/giFTOB2CrcTjgi+kv34vmsqXrQkLYcu7aj3Z7ba3GeyX8eWm
	 Nry5j394VOW4KD6l0VuSsBgxSWNe8aoJFYfMl3/9dOBcz14cWUpvvkf4Oj6iWTE9k2Rde
	 u634UPSpqGNBET5mwR9v+8lCmpY7fpKdjXxzQAlNNNyMsIQkeItq3tj+22q3nrMY4VLLt
	 fDHpuyCp8KAeUD93dNC9PTKyaETTXAG1MwcpvJTE647FxOc4ku4iEUMP8+nowEFx55g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180305;
	h=DMARC-Filter:DKIM-Signature:Received:Content-Type:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=xWMoBG3w1ZfuD41HBH5RbH95AfqGXUkfobnhzLlhL8U=;
	b=n7FJh7JsZbLAbGS8kfNN7f4ee9x0scvjwn6VUHnWmpYDZqRSwWxmtiP+Vk2pWNjhBKCm
	 hGVXDVy+pbXvcOTGdhO5R5Jfhn1ANQRlwvRYFLiBDY54FEEedgP5KlPaA/Qvhu6YdkD/p
	 M+Jx6/vfVmWWedTIfPFuy0uMnkVmrJVfdlrgrLE8E/oT8j57fQuwIqqAVOAbHZKPgCDFX
	 TMCufrAYr7vAtTJjaxYXnjTL2PHc7E8oJ3MWcfJK6PY2kyqJFgg+8qH3zXDQdaqQLmf7W
	 QhIlIp/fYpy7oFkAJ5sTIbdGk/3cKNXUSSgY4XPRo7OgAu6RJH90jbkJ9gH2ntz61Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZtahMld+;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93F2606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 02:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D93F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZtahMld+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Content-Type:Message-ID:Date:MIME-Version:To:From:
	Subject; bh=xWMoBG3w1ZfuD41HBH5RbH95AfqGXUkfobnhzLlhL8U=; b=Ztah
	Mld+fnRp1VejFVzbRusPOVk8xctu1f/gUgif8bemXfVwfC1HMxy6yzJTr2zZsbew
	JMNaUmNYlQvW5LNobiuOoqoth1c2WJrEh0sqcmxJ0h9yoQuSlgkR3HoIrVi6eAIg
	K3h5tF6Hqc4fWWgsTNJRJRfwUrZMhVjHDhsQO2k=
Received: from [IPV6:240e:342:53:c210:c83:9aaf:74f6:6] (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnr0U1iQ9rg9W9Lw--.10981S2;
	Wed, 02 Dec 2026 10:57:58 +0800 (CST)
Content-Type: multipart/mixed; boundary="------------XIk4Xu2sUkw9I8hQcfsgmkxa"
Message-ID: <f0c85b27-37ba-4ecd-a601-b265243c1a53@163.com>
Date: Wed, 2 Dec 2026 10:57:57 +0800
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
Subject: [PATCH] Documentation: fix typo in sysfs-bus-intel_th-devices-gth
X-CM-TRANSID:_____wDnr0U1iQ9rg9W9Lw--.10981S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUOWrAUUUUU
X-CM-SenderInfo: jprtjkqtqtjjivv6il2tof0z/xtbC8RYOI2sPiTbICQAA3Q

This is a multi-part message in MIME format.
--------------XIk4Xu2sUkw9I8hQcfsgmkxa
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alexander, Jonathan,

I found a small spelling mistake in the Intel Trace Hub GTH
documentation. The word "mainenance" in the description of
the sync packet frequency should be "maintenance".

This patch fixes the typo.

Thanks,
Zongqi Liu

--------------XIk4Xu2sUkw9I8hQcfsgmkxa
Content-Type: text/x-patch; charset=UTF-8;
 name="0001-Documentation-fix-typo-in-sysfs-bus-intel_th-devices.patch"
Content-Disposition: attachment;
 filename*0="0001-Documentation-fix-typo-in-sysfs-bus-intel_th-devices.pa";
 filename*1="tch"
Content-Transfer-Encoding: base64

RnJvbSBhMzFjMjE1NDU2ODI5YmQ4ZjFkZmU0ZGNkNTAzZWMxNTliNWU2MTk4IE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBab25ncWkgTGl1IDwxMzM0MzAzMjM1NUAxNjMuY29t
PgpEYXRlOiBXZWQsIDIgRGVjIDIwMjYgMTA6NDE6MTAgKzA4MDAKU3ViamVjdDogW1BBVENI
XSBEb2N1bWVudGF0aW9uOiBmaXggdHlwbyBpbiBzeXNmcy1idXMtaW50ZWxfdGgtZGV2aWNl
cy1ndGgKClNpZ25lZC1vZmYtYnk6IFpvbmdxaSBMaXUgPDEzMzQzMDMyMzU1QDE2My5jb20+
Ci0tLQogRG9jdW1lbnRhdGlvbi9BQkkvdGVzdGluZy9zeXNmcy1idXMtaW50ZWxfdGgtZGV2
aWNlcy1ndGggfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVs
ZXRpb24oLSkKCmRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL0FCSS90ZXN0aW5nL3N5c2Zz
LWJ1cy1pbnRlbF90aC1kZXZpY2VzLWd0aCBiL0RvY3VtZW50YXRpb24vQUJJL3Rlc3Rpbmcv
c3lzZnMtYnVzLWludGVsX3RoLWRldmljZXMtZ3RoCmluZGV4IGI3YjIyNzhmZTA0Mi4uYzUw
MzdjZWIwNjU4IDEwMDY0NAotLS0gYS9Eb2N1bWVudGF0aW9uL0FCSS90ZXN0aW5nL3N5c2Zz
LWJ1cy1pbnRlbF90aC1kZXZpY2VzLWd0aAorKysgYi9Eb2N1bWVudGF0aW9uL0FCSS90ZXN0
aW5nL3N5c2ZzLWJ1cy1pbnRlbF90aC1kZXZpY2VzLWd0aApAQCAtNDksNCArNDksNCBAQCBE
YXRlOgkJSnVuZSAyMDE1CiBLZXJuZWxWZXJzaW9uOgk0LjMKIENvbnRhY3Q6CUFsZXhhbmRl
ciBTaGlzaGtpbiA8YWxleGFuZGVyLnNoaXNoa2luQGxpbnV4LmludGVsLmNvbT4KIERlc2Ny
aXB0aW9uOgkoUlcpIFNUUCBzeW5jIHBhY2tldCBmcmVxdWVuY3kgZm9yIHRoZSBwb3J0LiBT
cGVjaWZpZXMgdGhlCi0JCW51bWJlciBvZiBjbG9ja3MgYmV0d2VlbiBtYWluZW5hbmNlIHBh
Y2tldHMuCisJCW51bWJlciBvZiBjbG9ja3MgYmV0d2VlbiBtYWludGVuYW5jZSBwYWNrZXRz
LgotLSAKMi41Ni4xCgo=

--------------XIk4Xu2sUkw9I8hQcfsgmkxa--

