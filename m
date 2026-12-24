Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798117886;
	b=lhCm2Yuhpf6GctPsVvTgK9pvI25n+kwcKe0lJ06lUg5j5dgKtqca7+sXqv33LTnHPkLl
	 gcapkE4zZX+7aitahkD5nTee9kbFbpJFSm066jxDsYfVpO5gM9Pli+xsNYqBJzYXsxBTW
	 /QXeszbUxxiXIwvsTeSMDsCqc1aD1flB5jnsE7qniCnHTDs0nYQUsHhpRdsqZPPYkDkyF
	 HEsiL30ZjuUkC4b29GR+GxkafC/ZNlMqep2Oyr3KmSt6hqGtM0Uz2O4uy0tJgxV0U6LZ0
	 Z4Bu3dY8sBro8R3PB4QW+46rKZEPgesztGNxRsjbiLEVBRhiAbqLSaRtB2RGfmhtgxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117886;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZUj0iDPibFUyOmy1xLRmjyv3CCOkh4exo7wP0cMd3Y0=;
	b=aehk5Kk6tIKeAuxesDznwKDFraoTCePj/kK7WVnoF06oQUdcyt8qEGLI4LB63HQ0uymC
	 s08FjOEllJKpCrQMEDDDvgTgs597B5snC+r2NJZ4viXU7qdkFtzPP5ixCzmaCabgJ+ANv
	 ql/rfV0sQ+8yjnsAeeUD+o7KtlJSWd1dL9XxhZc9N+yO1ls1sj2gfk0qdAJwSbt+MGEyj
	 XXA5LetB6CcefHJEFaGY9MG8HjQAE5YF364hm5XNMyBgtpMPXg1TYHkAGwAUeuaGGC63n
	 xZt/asejEHxrUddLInJmWyc7v9Ow9xnxIgvJp6HCWVlo9/IB5YDIAPi7jrd1nd0PhqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKAnFO+A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EB4606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKAnFO+A
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798117886;
	b=zYARGgD/y/Hz30OP7Fhp/rz4b4SLDpxyvhi/H6JQ1N5vZuCOwEuiuZHg812fSDvrgdu0
	 to24OFbVMNTCvnNz3ukQbX3gyFqjBQTxva7IVfMBmyPFH/d+Wh5f/Ike+bnVAp51FLygx
	 T1Cg8xo3L35/UbWSA+0ULW3+f4o8X9SFfV5UAFbEo91ep2Vdpq6+kE6fxOjzpr4IG/GxP
	 iZG9D2dU9lW9FUWy02rM2TH5vbqGMORjdNPvB2Uba/AWRf3dVm2Q5otcmgFT+shBSzFC7
	 DPgjkAWddF4L8+YZ1zrj2UtnYmHxlsI1bqVv0FoEMBbFd2cPwrSxJrKGPSqZeFkJs6w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798117886;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZUj0iDPibFUyOmy1xLRmjyv3CCOkh4exo7wP0cMd3Y0=;
	b=n2D12wDYtO+/wXOw8J4IMTpwz6s1PUMljuV8aZg0CRVpCl7o/BDsVgae/JCtH5orA66f
	 fxQlMd1KPvgc10nsO3Zkbb/C1IETZb3v1piHKqG3kbjsHSkl54ZMrPc7PnawxucwFtEsP
	 Pt35sMzenG+38mhA5P0ashHe41HM9X/j4WexkUI5LoDC+NEvDz6ikUcz+bQgS/FuH5sM4
	 JTPIiJ+Pe2g4NqjIH0ASRue1EhLnGqjfhONI1+Dk2hv3BsShWRo+PPdGbA6k20mcP54t8
	 noFF+AhqPlDUaBg8kGXBERKtrKDRzOM2y2/Yfb1xwlmsMG2Sof8gUti4s25xGE/CGmg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF7D21F000D9;
	Thu, 24 Dec 2026 13:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798117886;
	bh=ZUj0iDPibFUyOmy1xLRmjyv3CCOkh4exo7wP0cMd3Y0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=KKAnFO+A8Qu91wqkV8gvp3j1eD0jY8tiCXVEUv6WXiQ9VU8XcLMdaqJX38pUJGT2p
	 /fyxFTLXcEFvtAbJgIRFYPUefJ5T+D613sbOMcaFeBqpXmw+YLMESUWBOuD29smwTh
	 m31thFREkWlZM+k9k/44ZQBL6cwWEZG+dBPpb6CaA0AHxk+GIhSzbc+h5G9NC8RoeP
	 LtYDVLPSDhF2npGbBkY8PN4rSQz3BPRkPMjS57YRLajanqjhm7oldQmY2Y51sc1W4j
	 +vM5Z3Agt44e6kRHxTXSSuG3X/xkBmdz+cKPtCQlLSbErkWokWMKYFlD3zG3Dq34Je
	 8jekjb8OTuSOw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 06D5757546;
	Thu, 24 Dec 2026 13:11:25 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Thu, 24 Dec 2026 13:11:23 +0000
Subject: [PATCH vulns] CVE-2026-157638: add write-up reference
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-cve-2026-157638-ref-v1-1-684d7c372dcc@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBAFf6W8swtNatrgr4iHmKy6IlGyNgil/
 26qxxmYWaBchBWHbkHhKirP3MDsOsRbyFcmSY1hezsaa/cUK9MGZNw0Dp4KX8ilkCbf+zAEh1a
 +mpTP73pEnR9Zcfprnc93ju/tiHX9Ak7Y909+AAAA
X-Change-ID: 20261224-cve-2026-157638-ref-5dad7808a3a5
To: cve@kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-kernel@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798117884; l=940;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=c63nvpTpRr7EzWtroyAEg7ga2PDvgpwFaKVfrmRptxQ=;
 b=JDqRsUV6ta/5Vbz3Q9tPDqZtU0uJMylss+bCYQyRIlRuOUlnOQyvwoE4bQAKkiC9yCi+gW8In
 om+d7TJ/La+DbnGL2xv4H/8e6ts53EWvSla60b4FzNYhZvutUHmmnnj
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

Add the technical write-up by the reporter and author of the fix. It
covers the cause, lab measurements, fixed versions and mitigations.

Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
I found this issue and wrote the fix. This adds only the .reference file, on
the assumption that the .json and .mbox are regenerated on your side.
---
 cve/published/2026/CVE-2026-157638.reference | 1 +
 1 file changed, 1 insertion(+)

diff --git a/cve/published/2026/CVE-2026-157638.reference b/cve/published/2026/CVE-2026-157638.reference
new file mode 100644
index 000000000..a884cbc2e
--- /dev/null
+++ b/cve/published/2026/CVE-2026-157638.reference
@@ -0,0 +1 @@
+https://blog.jamessawyer.co.uk/2026/linux-router-forged-icmp-pmtu-forwarding/

---
base-commit: 88d445ca5b66e92415990a560b1b460677472503
change-id: 20261224-cve-2026-157638-ref-5dad7808a3a5

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


