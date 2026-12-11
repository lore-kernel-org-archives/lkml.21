Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982159;
	b=bJiVl+paHtOovJSnBGqxVQ2LXP6KsWG9uX1FG+2APTWky0vt7i+kU8zoAF9hsnwavJ6c
	 VBRgmbwsVmBANcznQzosVVMM7iIOS0EORldIJSYU3XXjAfLvLjkCeO5D2MekYpW0+g1MO
	 I2lMVjTMrTNQrLbZfeYXHUvpej9dcHkHhUn+F773JM+mlan1KnyWN0yM8tLrTomvkk6DA
	 FypprlOAdsctc78y/n+1zAPYXa9sG3JUxIANQGEMI71MGI4S0s2VifV5y00gSPZuKTX+C
	 bza+IYndu2HMJs/H1H48Py0nB53wWDft/n7l4ct+YlkCdb6Z0gAdRLaQuXZ52biP7KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982159;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZHvOu7nIumAwKLgSIH5/3UaFZ2EJNSMxqPMxc3Cw/zM=;
	b=o7g/tvJmCZN9pSNKvc13EGLWpOaaPWtAuhfdpGEEp9ojsHFt1Q/HfKKadbyxZVnWlAKc
	 rLcyuI+nua3isKKzimMMcwRzJPjsC+aHjB4QemEjXWk0nd873/59D+y6sUsNp7CDtXjbH
	 DmsFS1E3mIl4/BCMq0SebvArstaG83gr0SDuqx6pCfLPHtvZieC8AuX3QccG2zwqgQO2Q
	 SYF5X718w+ZMgm3jMxvepo18Yn03DZwPWNMalHNJIIJh0rXig5cgFzzETCZwvs7Nnd9J3
	 MKPk3D7q2nbSdHGZ1s/v+8ySjmTM0nbXEnIi092x6g4sx4qN17evmBSox/qlKWhoNAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=Agw0sWyA;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=IXUNinVH;
	arc=none smtp.remote-ip=104.30.0.229
Received: from a-ccj.cloudflare-email.net (a-ccj.cloudflare-email.net [104.30.0.229])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBE0606A682
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EBE0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=Agw0sWyA;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=IXUNinVH
DKIM2-Signature: i=1; m=1; t=1796982148; d=talkjune.com; mf=PGIxYXVqNm9o
	ZXBlMnZtcG5qMnhxcGkya25qYzR2d3ZpdmwzbGJ0cG91bnpkcGlpd2F5bmFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:HOV9n11YGxQPrz/+Db9XEcPE4wVlg4RUa+TERvbR96DwYWdt6Gam
	Lc8CINJIzmy8i0uxLUIsSEbifxdtMbzwqt8QEtn8q+ed0GquSx9sFcbhW/xISRZ8+DbIlBC8
	6Igjl5vaigieoXuf7uhXpLUe5pX60qf06/WkXPNzgmjUBql+5iENZbetuivK5VginKTmdkOi
	4kaz8gbJTP6KZ4HyIacz+VGm7KJ+41c14gcAbR6qDBREKPg0ilj1BpLF0QrxXrns28HrAtKt
	XYKUHwFqa5Zpnt4/Wy2T9zRzEPNJCLS8vs8vqiet3OWRq1LTPk5KNpW00wrlvXvaNGmhcqEm
	iw==;
Message-Instance: m=1; h=sha256:6c0HPx89VSFRHO/Kg/e9j6Wv2KY+MFYT+E5iQ1qI
	Ut4=:SQujMCFBY1gTJcOc1JDXt2sihbZEMdPf7kcLs/k9zIc=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796982148; x=1797586948; bh=
	ZHvOu7nIumAwKLgSIH5/3UaFZ2EJNSMxqPMxc3Cw/zM=; b=Agw0sWyAfhTQUti+uUixLNO4uUp
	PE1vhTpeDTr/PMjj046fbwyyCzv8kJ1uFWwIBs4uQsu2gIKptmft06/riIMZsvU9eQ29twYWSUK
	64cCoDanhTRM+bl34i/f+CuP/+5jHYOTinAZagrlP+ZamQrJolL2mPj2bZCcNfat1tgsckmqQqX
	XLDMeK+YzhgbNrNtKmRBvC1cMWzZn7oaH52wOJlSq5HLX/SDOM0HNfL4qf89o4KczmDNgNhoSrU
	svoJpsJkfTS+ZXb4PJrxZ0UGSWAyBjEgq7GM6xUkg4FY36g2V6aSAOuVjLHc9C4ywFXNo88K4Xr
	rgxFnCcqvMLCs7g==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796982148; x=1797586948; bh=
	ZHvOu7nIumAwKLgSIH5/3UaFZ2EJNSMxqPMxc3Cw/zM=; b=IXUNinVH1Onj6nj43U4sVyBi44C
	Rxil5ualihliEnzgZi7IyEF4GyVFEoBZpXweDge+MWRiPwi75fr4858IzWilr3Kxs9QvAALlIKd
	dUi7OUCERFqwgxh1Udlz7oMGKbRZpE+Kgd5QQY3bYwCvRxLAs/t/9g6XotFtKVAppDoynaVSLCn
	D8XYSmQ0nMNtO0IOtXKPRbuRbGpFZVCtnHpBir/Nenm89O5LWL+WGVj9kCvkvs5CeRUCE1Y24hy
	gJqirNKtjrDO5pULaxvgYpHlFNShqljKg0xdoEpbq9BJigCZ7A9IZfa9rls5rEmvWWVoil2NZa3
	ic7JFfaryZ8LN5Q==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <31FYvLTao1cy7yLgk932kOVwgx9viTRp4VnM@talkjune.com>
Date: Fri, 11 Dec 2026 09:42:23 +0000
Subject: [PATCH v3 4/5] RDMA/rtrs-srv: do not send more than the read data
 to the client
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, "Jack Wang" <jinpu.wang@ionos.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <gHnUN3E8fESRXieaRIS32bg0oviaKyD8GSyB@talkjune.com>
References: <gHnUN3E8fESRXieaRIS32bg0oviaKyD8GSyB@talkjune.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

process_read() reads data_len =3D off - usr_len bytes into the start of
the chunk, and rdma_write_sg() then writes desc[0].len bytes from the
start of the chunk to the client. desc[0].len is only checked against
max_chunk_size, so a READ that asks for a few bytes but gives a long
descriptor gets back the rest of the chunk as well: its own request
headers and whatever earlier requests of the session left there.

A client sets desc[0].len to the length of the buffer it registered for
the data, which is data_len (rtrs_clt_read_req()). Reject a READ whose
descriptor is longer than the data the server reads for it. The length
checked is the one in the copy of the descriptor that process_read()
keeps, which is the one the answer is built from.

A rejected READ closes the path. That is what already happened to a
descriptor longer than max_chunk_size, which rdma_write_sg() refused and
rtrs_srv_resp_rdma() answered by closing the path; and with
always_invalidate the MR of the chunk has been invalidated by now, so no
answer would follow a bare return.

Tested with a KUnit test (x86_64, stand-in ib_device): a 512-byte READ
with desc[0].len 131072 made the server post an RDMA write of 131072
bytes, 130520 of them a marker the test had left in the chunk before
the request. With this patch the request is rejected and the path is
closed. Not tested on RDMA hardware or with rxe.

Sashiko's AI review of an earlier rtrs-srv patch had already described
this case:

Link: https://sashiko.dev/#/patchset/20260612-master-v1-1-70cde5c6fdc9@gmai=
l.com

Found and written with an LLM coding assistant.

Fixes: 9cb837480424 ("RDMA/rtrs: server: main functionality")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 drivers/infiniband/ulp/rtrs/rtrs-srv.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.c b/drivers/infiniband/ul=
p/rtrs/rtrs-srv.c
index e4c7bb101b..0980682cfa 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -1080,6 +1080,14 @@ static void process_read(struct rtrs_srv_con *con,
 		pr_debug("rtrs-srv: Invalid usr_len %zu > off %u\n", usr_len, off);
 		return;
 	}
+	data_len =3D off - usr_len;
+	if (sg_cnt && le32_to_cpu(desc.len) > data_len) {
+		rtrs_err_rl(s,
+			    "Processing read request failed, descriptor length %u exceeds data =
length %zu\n",
+			    le32_to_cpu(desc.len), data_len);
+		close_path(srv_path);
+		return;
+	}
 	rtrs_srv_get_ops_ids(srv_path);
 	rtrs_srv_update_rdma_stats(srv_path->stats, off, READ);
 	id =3D srv_path->ops_ids[buf_id];
@@ -1089,7 +1097,6 @@ static void process_read(struct rtrs_srv_con *con,
 	id->sg_cnt	=3D sg_cnt;
 	id->need_inval	=3D need_inval;
 	id->desc	=3D desc;
-	data_len =3D off - usr_len;
 	data =3D page_address(srv->chunks[buf_id]);
 	ret =3D ctx->ops.rdma_ev(srv->priv, id, data, data_len,
 			   data + data_len, usr_len);
--=20
2.53.0


