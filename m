Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091778;
	b=3koKoQa+igD2zbUrbJHfjZXtavnNfnWfuf5J1i1wJt9HCGsd2SMT5mCULIrh3+0DDwNm
	 fPbZDkYG/fyCQhmVKyzhi38k7uaOcjVeLgmBOCe96jivqlZmy/zRb+9XInT/+jqlN3Svt
	 h/JHU+gsqEjAU09WCLQEY/O1ch4PRxohxce/LalvUPaKHQroGMMMFn7+CxWV5oqdUpt1Y
	 hyrYcteO2KfxzT0Q0v4fl1nz68+TJ2RvNW0QVj805eSHLC26YKUx17VmOHjx+A1DwNN+v
	 qfkewlXeqzKAIOP1nJ3tckqybDa9MwzjNJy6/4Upl2K0vSDMWKHFvYMpIXi6QAprb2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091778;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pQgSUOIqoGsp7TjqHxsC/ZaLpKz3Hn3UOi1JBU+47Xk=;
	b=YxQMGXVgrCcbyb3bNNOa1qtnVWy4t9Jg2fyyO2/m5GihJaY8CXsTaeiO7jZmxTHRtEyR
	 yMlQ1wMdPY4l6gYrudiBMheIDF/JLnnCIT2m3KhhMIeGedohvQpbXfB4PGxhZsOGtA8Lw
	 4ksGdJcwgrC9KHVWkkh/UwjQZNylSbcP2rceZfhg91i3gIIKOuCp26D+M4lut4GctZwjs
	 XXo6DqRhUWwW/uELxHCqMLrtf7RpRkBpr9f8knDcEUsjQ27+WI5eZSraNWP0IaiygjZPe
	 1MMwWxnmcRUlqQ1Jr8CVmbaexVJwXHH0gADHJGq6zt0C8EB1zD6aG/vJ3MFufQosMMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=jndYD1mN;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=H8Kt7NaZ;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C49EC606A333
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:22:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C49EC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=jndYD1mN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=H8Kt7NaZ
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 9FE8E14007B9
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:22:56 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 30 Nov 2026 21:22:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1796091776; x=1796178176; bh=pQgSUOIqoGsp7TjqHxsC/
	ZaLpKz3Hn3UOi1JBU+47Xk=; b=jndYD1mNYEdultNl4hc4CfryQ+PqsgH/ZwBYx
	8oZsxp2XTyOQtAmmLqghgIz3C40GzPcFbocj22QhFoM3Z++DxBlFo4cjs3iN5iT6
	JYKZqGkRSfH/BUjgBkZ6ws8POqjT6yyrWrvxCvKbpxicF6NKssP+9WqcKLyADPZM
	LSoZTFIE+90cx0HlGUOWGe4yE114J44D2FYH3t2jqOhnzsPH2vvAA6cM7+6HZi8M
	5Pj4kZXJ8LfoOYotix1rCimRcePBOndD77aIe6PuAW5GtCYhm3AexHpkRTZanGco
	nnMkruGr/1v5798iQWGCclTT5YuT/XvB0Cyhd4kbduIUM4ImQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796091776; x=1796178176; bh=pQgSUOIqoGsp7TjqHxsC/ZaLpKz3Hn3UOi1
	JBU+47Xk=; b=H8Kt7NaZfCmiVq04Gw5bAoFxIbb0MsF93vYi462RHnWgHwPDgvu
	/vkSBAV5h1Ravtu9M2+tTxyGtEwBsOBeRuvdTWgJyqjAhAlD/42xpZmEz7ecfDCl
	/DWLkCZNuaQE00U6a2rRQoXWyb7mI2lOvgY016TJcm0hynGNBkFvRZgaEn7D0qFG
	v7/WthJdEhYDUt451rthWZV+6qwI9+xQjpLXzIueXaLU84bol8faW7z4rGyqVDmU
	wGgTvKIdw605pl6Bj+VJbXdAFwxVroccggLAJijrhC7jE59ZEsbtqA5cTbwfnC4B
	I+19sJyaWqg5DYi+PGXR8RjUWMI5wuGZHWA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796091776; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:R11i7WcFQbCR8EQ280EjdBPDJp5dXEN2C5RZL0AVwEVpxgH
	pSqaueBoQ6JKUAPpxuuMUD3LtJasGO0kZCO23s5B4PZxZc9bpTkIuEP1mIwzdrcp
	CXatuWk9yvjD7DSGpa1Jo08ilWjMzdXynaERwJVZHI1xXi312QmHfg3p4Lljgh8+
	nVJfIKc0uNZaqNZ+dNkFIwZ9mOx3XYiJtZTFtAMUScOAjJB1PlJ9enKhzHmHo8LT
	MPX2u8EffGve/XFwVufKQRoshQyYRuw5L3ORbJpkoOixU49IKOzmKvUXDluxkNn9
	LX1LL39CdN4tGQqqZT2oEejTRDyNYBIx7GqqMpA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:DjVtJzoc8CZw47CK3RjKdchkhN5yY3ackE+49QyQUOM=:Wyy8tWQwBiUD9VxPG9ksGKXWUFszNcU09Iey81PFlAE=;
X-ME-Sender: <xms:gC8OazUxypxiz3_ieV_frhn5wseZaYqCzSA7BU8uS5mt6eBjkVfYmA>
    <xme:gC8Oa8T_10sx29VaaAprSCqRQkhCEtUeWXPJG5iL-gKFwGN8o0Wx594cWXpAi4KKF
    27dUoyfKuy9pMPu5spm4bsgoKCDhE7e-2pKAndnN3Zn92HK6FcpUyYh>
X-ME-Received: <xmr:gC8Oa9nSJmOoqGpb3kHUJ2Ff2Krg_2eV7j_5PIfk04GvEvKs2j4Ozy9WuGTWBz7I>
X-ME-Proxy-Cause: dmFkZTE8QA2zGA6Cb1sVM0lFMXmk1O6F2kZuOEjOeOp6DNP1Zl2EH4pj/Xk4tm+iGG/4mR
    CrQ3xw4gsBYNNsV0n45YVWlQtKJyuA6IXP4onk4i/3DVYINJEdCiYKyllxs4AFhz5+BLml
    cM2Q7CWyi7cHr0XDf+0FYd7HLrK2F0qZvFg7OW9YgwBntHtarpdwdaJxf+bqXRDZPSx5iA
    J4koLxI63U8qiscS0j5JrDBmu+HCj+MEAOzKN2HKWDU2qOg8ShfsC2L5inCPVy7J5vToqw
    obs1s1xKZWpC5qhiVZwF96Qz4k9k00X0ElXnq98E2vYhFG73AFXMLnPqcWpj93H26RSEW1
    6wKcKp3embXHWzz2KA7SfgZ6ZRDhFxKnCjj8Z9zR6S6h9Pe62KJYomuHQGOe+4uEV4oINW
    DTMS5stVskMjpRoNQCGtXtn/QPQ1K3l6cBNlyZ9kEL0am1oEdvmbdtg+yt/KexYvvNoKol
    at2RKwIJ2UWBZHiFA3zuiFz/A9pBwgCLuwjdJvoy4OJ4nlBjojmuFCQJKaTbhYqY/qccSx
    912cxS3uKuKk3zG1IpslFCvf0amITCb9Kn3HEQ1rBreXSKlON4wAVhGGXJGvkUHt9BtmhN
    zLTWoiDw9XAh5X6Lj0F1yBdZW6647IH5SUuBElpCcz/sAq553GWx8rr9/7Uw
X-ME-Proxy: <xmx:gC8Oay4cUPkUBvi6uwWyT8p2XLTTPmjRJlTTmh9QMiXWltVc4y7vAA>
    <xmx:gC8Oazivr3Ki0Sg9T9SlHyqJBliy3KmDkA78rKqzknXKDHjqHYsGKA>
    <xmx:gC8Oa_HlQlK-1J9w_OHrxzTiRy-A0KJaB3LllQXxSBCPT3mydo4H9A>
    <xmx:gC8Oa5Qry6xhcKNFDyX6Z7bjTpTaPB2mfG8zSn95zjU517OE-6MJCA>
    <xmx:gC8Oa8R04yxWEyXWRMH25pybW40mkltcXdNU4jUmIBaEpVGPWP2VAM_1>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 21:22:55 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: [PATCH] ksmbd: fail FILE_CREATE of a named stream that exists
Date: Mon, 30 Nov 2026 20:22:48 -0600
Message-ID: <20261201022248.2167102-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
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

An open with FILE_CREATE of a named stream that already exists
succeeds, and the client gets a handle to the existing stream. The
stream lookup ignores case, so a name that differs only in case also
opens the existing stream. A client that uses FILE_CREATE to make a new
stream cannot tell that the stream existed, and its writes change the
existing data.

Fail an open with FILE_CREATE of an existing named stream with
STATUS_OBJECT_NAME_COLLISION, as an open with FILE_CREATE of an
existing file already fails.

Signed-off-by: Ian Bridges <icb@fastmail.org>
---
Tested on ksmbd-for-next 87ff512becd4, on x86_64 with KASAN. A script
sent FILE_CREATE of an existing named stream in several forms, and the
other dispositions, to the base and to the patched server. Each
FILE_CREATE of an existing stream got STATUS_OBJECT_NAME_COLLISION and
left the stream as it was. The others gave the same results as on the
base. smbtorture gives the same results as on the base, and KASAN
reported nothing.

This patch was developed with LLM assistance.

 fs/smb/server/smb2pdu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 89aad1acb370..bb46c85c3894 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3712,7 +3712,7 @@ static noinline int smb2_set_stream_name_xattr(const struct path *path,
 				     xattr_stream_name,
 				     xattr_stream_size, xattr_stream_name);
 	if (rc >= 0)
-		return 0;
+		return fp->cdoption == FILE_CREATE_LE ? -EEXIST : 0;
 	if (rc != -ENOENT && rc != -ENODATA)
 		return rc;
 

base-commit: 87ff512becd45a08c44fd47a9f03e607af9ef6bd
-- 
2.47.3

