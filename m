Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.42.244.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424717;
	b=ssq12CkvBf3ms6o9PWmdiUt57V1MKOqyp9ar/jdYCDVVw+7jYc9oTtnBdzp6FmSgkYhX
	 hVHGThs3Z1xMUkY/ORZtG7lMks6JrNj34olsCqTUp45WfvfleY/ZOb4cJWhenqfJM0r7P
	 ZWbZwdukt5fgMhiC78iZHvQiM9FZYS593OzQwhrTizP1Ih/1L9H5c+G5eWeab707KwasM
	 /uLYU5KyUC/Zf7q8YvABMXYBnEN61F2LkK6w3Zus32bhcAY6dAtYsMIJGu1ZixCSZgbCD
	 l7V94xief3P0+x+8AS+lxLPi+1y51AfPFu0lZJjmO6GbIZgv9jwao92zqCp+TybaelA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424717;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Organization:Content-Transfer-Encoding:
	 X-purgate-ID:X-purgate-type:X-purgate-size:X-purgate:X-purgate:
	 X-pfmilter;
	bh=CWucj9kY/OUSB1BmXcnLBfjKO543USCAkZeBmVM9U+c=;
	b=TZnBC60NZ1M7gy89WjOnEY0wmpYIf8E5g+CpdcHEkU2RyTBysL7gY5HU4HFszXwWg09F
	 8Cc2athR15/pjX0K3sIn7zx+aK0kEa1yUML6Ks22F4pCafnFX6uE6f/xUg3sN66+7/z8Z
	 7WRgbRuVjlfaShi1p2GqI3W+w+VA+aZ8BpaB+VvyYRTDYpxqphmoJblo6K7Xtnfx7F70P
	 K6V5qDqv4tmWfus/53mL6BcUpSlhLf5/E9L2OqN77d8RBJTneEKEik1YMIzt+ENBETfKb
	 Rp/eQmC9dVJ5RlqdcV9Cbib8z5tKVb2dSLEH1FngNXlYBDpYUUoiPK0/Gofk8UF/VCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=avm.de;
	spf=pass smtp.mailfrom=avm.de;
	dkim=pass header.d=avm.de header.i=@avm.de header.a=rsa-sha256 header.s=mail header.b=cT1dVOYB;
	arc=none smtp.remote-ip=212.42.244.120
Received: from mail.avm.de (mail.avm.de [212.42.244.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72372606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72372606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=avm.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=avm.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=avm.de header.i=@avm.de header.a=rsa-sha256 header.s=mail header.b=cT1dVOYB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=avm.de; s=mail;
	t=1797424712; bh=z/wqUtis46Dxk1Om9gk7amEG3Zf0FgUP+eNLGZGEDGA=;
	h=From:To:Cc:Subject:Date:From;
	b=cT1dVOYBBmnGuCwsMOKrO5dbxFSt3PjJ3SdM55OgnddSGfE93ZLWQmQj7qgt9P6FZ
	 VZRjmaiYXbT68fPyxTyQCVFW2HzWlmbRvgrilTrrUm/tahnCpW3j/tC1CZ/fmgx74H
	 p1h1x7Dhdl5d9BC52c4Mj/QOCIh51GACmGf/L7Gk=
Received: from [2001:bf0:244:244::71] (helo=mail.avm.de)
	by mail.avm.de with ESMTP (eXpurgate 4.57.1)
	(envelope-from <p.hahn@avm.de>)
	id 6b228647-0457-7f0000032729-7f000001e184-1
	for <multiple-recipients>; Wed, 16 Dec 2026 13:38:31 +0100
Received: from mail-auth.avm.de (dovecot-mx-01.avm.de [IPv6:2001:bf0:244:244::71])
	by mail.avm.de (Postfix) with ESMTPS;
	Wed, 16 Dec 2026 13:38:31 +0100 (CET)
From: Philipp Hahn <p.hahn@avm.de>
To: Andy Whitcroft <apw@canonical.com>,
	Joe Perches <joe@perches.com>
Cc: Philipp Hahn <phahn-oss@avm.de>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] checkpatch: Fall back to hash if read filename does not apply
Date: Wed, 16 Dec 2026 13:38:25 +0100
Message-ID: <0b85e24ab1a5c6decb17c5a17698d668dbe5f245.1797424667.git.phahn-oss@avm.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Organization: FRITZ! Technology GmbH, Berlin, Germany
Content-Transfer-Encoding: 8bit
X-purgate-ID: 149429::1797424712-88FC797B-F2E106EF/0/0
X-purgate-type: clean
X-purgate-size: 687
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-pfmilter: host: postfix-mx-01  mail-id: 0E68EA0277  external: no

From: Philipp Hahn <phahn-oss@avm.de>

Print the commit hash instead of an empty file name for issues found in
the commit message.

Signed-off-by: Philipp Hahn <phahn-oss@avm.de>
---
 scripts/checkpatch.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
index 8acb682eb7a0c..364694f5bbbf5 100755
--- a/scripts/checkpatch.pl
+++ b/scripts/checkpatch.pl
@@ -2936,7 +2936,7 @@ sub process {
 		}
 
 #make up the handle for any error we report on this line
-		if ($showfile) {
+		if ($showfile && $realfile) {
 			$prefix = "$realfile:$realline: "
 		} elsif ($emacs) {
 			if ($file) {
-- 
2.43.0

