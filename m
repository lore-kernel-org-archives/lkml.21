Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891383;
	b=0rHzC47zLqNsgnILOkZxfEbAnEATiO9aYk9vzOcgtaPdnG7LvS8jm2FfnUXs+JwjsnCE
	 Bo6YyhyXB6TzVr+Usi4I7RjlDgEEpXMOW6xYdl+f7lJU4Grbzwyogd/YxZ2/+LQd9XL6j
	 xDcSNl4ou0sp6CkTVIfolp0Tr9H2rhT3Qgr4gJIOVIU/kmk3ADxTA3E6+CNDYC8pUtHKq
	 Sy8GnHkZCpyl47rWPVq9V9blm5AH4KR4BDzsLA7lfoYeJQ8xqz30EZvd/2A21YW1zKXv2
	 ELLThXvusYzI+k723E+X0gwjkhTIQgjndmfF8BV5U69No9LNaOnqni/AmmrC9ugjWiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891383;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bsKf8mvn5mwUXG8GMkm77y4WxyzNACHNWTuR058orQI=;
	b=L5fV+Wbcg0jLzdIlbADYZSCCxwWEjvS/5gYrDMj5nwyertYGsRAzhf+c8gYXyi6EU+x4
	 tkW4pogs8f+AiMmnSL6ZyPs9x2JeMTPrzqrZe6kZRG66UPESAJuh9QrDK+fXcZ6bezR8L
	 njV3MCxxw/cMpZOaJumF2+0MV0AjO6TeLfx3N7QKgOBFIpqRJn9IeclUNJiqS/yVRSv4S
	 +L7Dsydu9kE06WSugC84cVqO1nenRRW5Gbi96U4KwvZuW0zSF/kvOV0aWvbH5LjdKSgiW
	 rhCwqOLuMJyZg7ClKD2mleBAmcv7ku8hFYc/u2EjOUReFGiHGOJAFgJrrk0QBptLj3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=bEet2DJY;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=H405ZsAJ;
	arc=none smtp.remote-ip=104.30.0.229
Received: from a-ccj.cloudflare-email.net (a-ccj.cloudflare-email.net [104.30.0.229])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46112606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46112606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=bEet2DJY;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=H405ZsAJ
DKIM2-Signature: i=1; m=1; t=1796891382; d=talkjune.com; mf=PGIxYXVqNTRj
	M3A0NWdxcmxneHUyNGRhYXM1bWF4MzQ0Nmlpdmx6ZmY0anlmN2lsNHdoNHFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:WbfitBsZuPpxyXQ238wfPN3buHGQDMHRTBzp6q56JOpbZDh9a8Os
	Yt9BotzWIXcUEz6jbQMqnwvvQIFF4Jix/VjqcbPJ5X886wRBNRH7IHGgNBbF7WGQuyLkwAtC
	GDjvr21UPHoT+RWtLZZ4Xfcf7aUHp/aL8ZvpN3vhLfK4JyGfOr4JQvJ/7p/za06H5H8ln8y2
	zA+Na3ojwX1wtEegTIKN0ScWZYWJd71Dpis/BjfhEecrnJraFEAncAIcNdQhP4on0rc1W7if
	HR5r9QvSnT7mn8uVSkNhFn4ZM4Ueoe/2wKxI9rchIbAeKl4k2wzBJ1nxCIsmXQzSOdmCLbp1
	4g==;
Message-Instance: m=1; h=sha256:zlNhmiIwG/jVaKjjT3pGGrc/KWakwGRPAFtC52W4
	jrg=:m0nnOqkqaM+cp5CegliOHH1LMnCbx4SWInhfEiAc1LI=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796891382; x=1797496182; bh=
	bsKf8mvn5mwUXG8GMkm77y4WxyzNACHNWTuR058orQI=; b=bEet2DJY/qVlV2LAYUDjn/GhsLD
	2E37utBpIwvYBIuLVdP43cMPpV96uuHxUe2EepVoU5amFmhmfirWA5Ji+KPnwlbJ4Qn1d0tz8ds
	o3yy+cZtphcXAA4wm0BeB9C08M1F17qrcqM/VJdx2U9ipIhXzL9hLm6CJq10PU3sQgOXKitem/b
	AiVbXNUD/z1FiQw6ySmxOFML/aK12f7CYONU3gtpZi2s4GQUAj0RnGUqS2T2Au3Yo0K2sTK4muL
	SsCzA7k1CaCaw/YS/8+b5kPmGSPwHAS5v1DBLHq4fgiz9OP+qki27j18Bx2rTHKu4QhKdq983vp
	ewsKi5rJjocTM0Q==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796891382; x=1797496182; bh=
	bsKf8mvn5mwUXG8GMkm77y4WxyzNACHNWTuR058orQI=; b=H405ZsAJAnD6Xi9bpbHskh50PeO
	h+FJ3qTAnCzwtY29o7L2+iGsx9LfWUItmFYbLQNGmlEefHeTMz/uD2ZTMzinBJKjt2/U+cn5d7o
	9VKdr1MULQtWyFvXSTmAJRHxW7KFqnz2JPCvd74dZT4TkvAjkTkvU3m8tIlQe0Y0w5iZJb2MU4F
	r225HGyEuZILFJ8sXew7JfCaJ7zq1s/e9MQu5c3kXvWa0KExv4HAty4+LhqFw8i5ZNP7AZZv6JU
	p87FkKVgzbPpCDhhbk6ndTwEnJ2j1VK0Nvs34HZyAdcOCxLeFT8WOrwgXttbE6wrinctib1Ubpd
	nl98lOk0Rtd2mwQ==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <pK89RpZ84E3VVL8VA35PlKTf4tX9LKHiNkuW@talkjune.com>
Date: Thu, 10 Dec 2026 08:29:37 +0000
Subject: [PATCH v2 4/4] RDMA/rtrs-srv: do not send more than the read data
 to the client
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, "Jack Wang" <jinpu.wang@ionos.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
References: <AeNKJ93rUEoOmlxAbrw4ZjRHl8Zxomz2sPw7@talkjune.com>
In-Reply-To: <AeNKJ93rUEoOmlxAbrw4ZjRHl8Zxomz2sPw7@talkjune.com>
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
index 6d10bf874..ee9d104a9 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -1077,6 +1077,14 @@ static void process_read(struct rtrs_srv_con *con,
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
@@ -1086,7 +1094,6 @@ static void process_read(struct rtrs_srv_con *con,
 	id->sg_cnt	=3D sg_cnt;
 	id->need_inval	=3D need_inval;
 	id->desc	=3D desc;
-	data_len =3D off - usr_len;
 	data =3D page_address(srv->chunks[buf_id]);
 	ret =3D ctx->ops.rdma_ev(srv->priv, id, data, data_len,
 			   data + data_len, usr_len);
--=20
2.53.0


