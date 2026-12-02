Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191588;
	b=kivCQn+EMIeQD5VNVTGiDzROMGAXAicSB4rpIMlzLp5c8LfxYQCVINJNeg8RasJcaG7R
	 Jlc3X9AUHimlEyEfJtcia/Ym2R2b6Q+/f6qU/ni4af3unO7pihkxVoR56P/1OxCZf2JQE
	 Doj4DM5TzV3XrhS1yEzpEI81o+Cy3jp/67Lnu4/sK787S/TzfSJZrW6G2pKnAUJypQcLq
	 kzMGP7yGqEGDcdilqXIAbsaNSqhjzGLQm9ladKZGoFBSt3XDOSJNPc6PXvDeQPZXo0izW
	 1ubypb/XWGCYjUiIuyKYyzNN7nYA1CC643iLvJ2uvPH6x1Z7R1wVppysh3wlDmiX4Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191588;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=Wtg5Fp/LAl0ZyClgnrdwaJhGly95seqXEaSB/re80KE=;
	b=cJ9v2AH3WcA8FEu4CTebgvMfnqIzZ6ECo05iarkYKqqjElcQ1h2ypBtq5rX7XOYfqqsj
	 8JXC1l89MOnOKzgwFDfpnpy/mCxVwSDbHnzZ382RkrN2gcNPx6KWqUgCwd9HaeGxCGZ34
	 j12wUUuru9bCN/zzMQAmohkqvZf/E2MnK40bsV6y/eicm+kKfsfEdTUye2XosZM1OB+WY
	 qA1/2GksbEbF+fIBMoNvKZBzF227i8LTJtLKuXjCJR606Cvy1XbVStrX+RM4LDsoTaz2/
	 9EDlDDyTJqG8k+3tFVwyKd9I6OcqIhkbgoL6MPKdD/GyLw/IA9Vdnud0O++jLV3SHuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=A44uoeqh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Q4ZmEpWk;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A10C4606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A10C4606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=A44uoeqh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Q4ZmEpWk
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id C8007EC0064
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:06:26 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Wed, 02 Dec 2026 01:06:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796191586;
	 x=1796277986; bh=Wtg5Fp/LAl0ZyClgnrdwaJhGly95seqXEaSB/re80KE=; b=
	A44uoeqhtOeiLEdNYEZR/fqngWwuoQX/s1hDvCRKRyOIKNt67Lcmxcdm7GvRzfkV
	4f2VyXO9T7l8SGwDceQcimPTKnCZakOE2obhBl7uek9NTZ89hUxYJCg6O1lTmors
	g3Igymc5ns6ohavmlmpT6+BalsV6Not12t8xVaLJqUoNs8/BvrHF+3An/AFNlv4Q
	LCazlNnNu+vusl2c4ZthERcPcOwPplYBCvrgByBALSWY4sYIHu7es2fe4U5+kCjM
	Dt6j6MfUp1R5DiFP7/K3Oc0pXXPrZE/zulbcYrP83maCN5unCaJPnBrZBx4ZkJP6
	yOloO8KRRS3sWvTVZ2v0ng==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796191586; x=1796277986; bh=W
	tg5Fp/LAl0ZyClgnrdwaJhGly95seqXEaSB/re80KE=; b=Q4ZmEpWkCKOoCpWdZ
	itXVYm6L/AkfZWeqExWp8VI7QEbrncjfuETEpKr9g6SZGbUcW1FS40ro8TCdhGt2
	ZiX41FL1erF62U+bKohfEXEgQC2fzJLBGf1RZaoFyCwUN5rMQzOnNX70IvI7V3wH
	LH1yAH1/3ael6ncYMDMPqDz3EeenCPN1GiHIcY2FfRz4gXihiRrqe/1fiBf7DVck
	gSifvpDZRDvXS48tGlGv+LjbiJ/9TGGi8zsPX+VDWWQ2IzKUTTS+uxzqlSFbV7kh
	6EavnkXRRtRP6Mpln2BXR1AB54SbaABQ2LERE5SUitP82CcxnNDZq8NYAUDcCct2
	lRAWA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796191586; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Roj2jsu0Zkh1yBFgJlu4EIYOv92ZwmQb9Lt5kkM4Yui15PO
	gsKSXg9ykBq8ErxA1kwh5iWDkBbd4Ouq9InEagO2Sw8PZGFP8qn51JlhYyEC2tCQ
	PfzNy6L84xrfg8c54UQI9vqP670LRWNGK3N6Y7oNNGIdPbuBOFK/0oHvSHbWxKa3
	zzowTtzKVVZG4U4op6VDLUssLA4YTRifdDhiqV6B1Lpo6QwOXr0FzE35CqAeLe5v
	rmJOIne/UgKI9eyDffunshBajBXGytD2tKYJv0nqGWcQFu6q2ga/tjYiW1kfuCjf
	gQ77bu7dtmA4C2zw8sXPufv/TcXyv+QVBr/KQ3w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:pPPVVu+CExzUfzZvwT+ScmV6lhC66XwQyolew/I/cu0=:COdmkzCbOkcNZYbCLNnaIDViYP0Lke+MSKwdK0sQupw=;
X-ME-Sender: <xms:YrUPa9tU75JsFFwSMPzYyuS45HF9GdNdj3r3XZL2a5xJLm39e8RzaQ>
    <xme:YrUPa9b3p2CEEzJIuJiDktG75fCxvEPrqsM21APm7I9AmpPH6e5JZR2sTignsTOxA
    BNPb-G3z4PKLuyT6WWWgwGpAtd5amqwiK57qF_vlQMqwTr7LA>
X-ME-Received: <xmr:YrUPa2Y1mZnibTjbCCJJHlxPwEn2hjLAQaoc-1MS84IY8DTRmRLr9RlCGtPSbIM9q3uzVvOpxgoz2MGi6AvyjkpPBwCk4ng>
X-ME-Proxy-Cause: dmFkZTE3yiVLxYK42+gUVc7HGVov1LwIym7ckVXhOzQmSDGzgvnVOY8BBe/GemA26GgpmS
    exCy7yEPlRNGJhyykSBLSL4nLgyA7ZUXcxjiawv+EwdXS9WrxoQyzjmwXk39CQQ9TGCi+f
    HUvTkNde2EYwnVRonIEJG95sbHBI8uQb/mt++1p6tEOjnekZ63TYZpyS1znTRnopppZMH1
    T78arByB2n3UXYhbyAMPvgzHgu7WQDdEbptSXA2NwnLi+lcUKiGcqppy9dB/XhgGs1RZ3R
    n2zD5RZR0mVY1nArAnFdutZj7LzOvzqg31GfEdWwLk+YLNzwQLH++82YT8Sj5cCysy1tPc
    HntvXVhP0ExYQiqwWKqeDRL7L2mWWocpAWNLpDc8THrWWW9v/LgiCE9OzHdaWrEfqQw+md
    /bUq0CyqmsjzmlrvATX+1GYW/QSwcjVdUJjCgy4auR0LlW0oW9duGeOhxjJknV+dG+yslX
    Vfk/bgESHQ36lm6v48O0jyIFVlEd6wZ3wySCuzD8m5KfkZP1oFc+duQ1x97j0Nv7Njn7jS
    uzJNo0EJXIks5302opF1+yHnpuW5S26dKpQ483fD8xVk5j4VdbeNT1+kA59siQa4qfOIzw
    uNEpPBBRapM7iqh2Pmow2+iZRN51VZfoYZJef7fzWVNC5VKNhqNsg7Ezapzg
X-ME-Proxy: <xmx:YrUPa5XhsiLQVP11YbOZT6yypEU4IF9Bx3XsePOkGJ9aGHBkeI2RIw>
    <xmx:YrUPa93fVkmnTfQwi11TX_1UkL7KI8eRXYz2G84EgGV3oQosUk-SDA>
    <xmx:YrUPawbMhA6MD_V2Z75IsAGTRg_ETqzW36ZPqswU59JzceXsF4-IXA>
    <xmx:YrUPawpMX9b0eqoIaclJ405eTfu4jc_miWPHcjiRaHCKDSi1SlMTmQ>
    <xmx:YrUPa0fApq7Ue1ZUz9ygpWm0c0WQHRWMqKMdEooPO9wnnTb_AVHAvbhE>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 01:06:25 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 4/8] vfs: add some allowed open flags to vfs_lookup_open()
Date: Wed,  2 Dec 2026 17:05:04 +1100
Message-ID: <20261202060607.2627366-5-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261202060607.2627366-1-neilb@ownmail.net>
References: <20261202060607.2627366-1-neilb@ownmail.net>
Reply-To: NeilBrown <neil@brown.name>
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

From: NeilBrown <neil@brown.name>

vfs_lookup_open() must allow:
  O_LARGEFILE so that large files can be opened.
  O_NONBLOCK so that break_lease() can be asked to return -EWOULDBLOCK.

Also allow O_NOFOLLOW as we don't/can't handle symlinks.  In fact we
should enforce O_NOFOLLOW for the same reason we enforce __O_REGULAR.

Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/namei.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/namei.c b/fs/namei.c
index 441560ba755a..afd001fe4391 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4750,11 +4750,12 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 	int error = 0;
 
 	WARN_ONCE(mode & ~S_IALLUGO, "mode must only have permission bits");
-	WARN_ONCE(open_flag & ~(O_ACCMODE|O_CREAT|O_EXCL|O_TRUNC|__O_REGULAR),
+	WARN_ONCE(open_flag & ~(O_ACCMODE|O_CREAT|O_EXCL|O_TRUNC|__O_REGULAR|
+				O_NONBLOCK|O_LARGEFILE|O_NOFOLLOW),
 		  "open_flag has unsupported flags");
 
 	mode |= S_IFREG;
-	open_flag |= __O_REGULAR;
+	open_flag |= __O_REGULAR | O_NOFOLLOW;
 
 	error = lookup_noperm_common(last, parent->dentry);
 	if (error)
-- 
2.50.0.107.gf914562f5916.dirty

