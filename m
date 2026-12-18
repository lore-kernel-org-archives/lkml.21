Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609255;
	b=rdMIJeAlHwEL9A4CUbzN/wu/nerFNL+f7ag8OjxhVbfpzWZdWCKIPsBhG6fRksutCMQo
	 QHZ+roeEXONwmr+K5UYhxUkMcNCsSpW0hlk4lk+lU3C3wkcmhuEWIw+c92dctefVYXvYA
	 7LEiFO5tkSI/T7mimmIAmmLm4zIrbkGZPLc3X3lkAiOYAZWZDPG7F+6DbhSc5LyrduFED
	 UytZqeONF8CddE+a9atngSCsgLVVbh900ML2BsdIAMAkBuSszUHWvyQEc6M57YXLDj4SZ
	 t478Yn6JnVLgJlbw0qttcuOpI5kdsae9Vda7Yh6M/7Y05LBP2vpaHzcrTCRX4MQOHIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HzdG141pGIlCzVepJQHXBVjPuYXg7yVAVimwr7AdOXw=;
	b=TF1EEFagP4k5NO+vALNhK9Pzih/MeSGLw40UYwIe8Bfj7GPkhjhKF8Xtb0HBxk0L30RH
	 Y+i1yqmRKykiuqwEoIbdTXM9vA3qv9hPSd6teKMQ+JTsK34+K0hrwlEAe0R58qVy9vcCU
	 goi8R6NQ+7CEDdm0rvxpShNMAZv+Mde8pGqhU+QbeAwFw21dmTRQjNdEhiUUc5Wgmhptv
	 1Ywh4LGNlR7dZMINnLkh0IeXJr6bMGOg3ineOeq1R95yDxVjLp/3bq8GpDRvdEMFbo36J
	 gJ4Rvq7yxaQfcze+uATHuHSyXSvlk2dtfSvnEraRK8HgDaUc/5r1utyQTJ6UxKlSuXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CwDn6LqH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6A0606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B6A0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CwDn6LqH
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5605ae666fcso5901cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797609253; cv=none;
        d=google.com; s=arc-20260327;
        b=O4sL20FOg0TSXfjxVq/Sl0JUWYRszKFmtoRIrcorZW/I0MUizmhC2foZ6W/Vo7YAf0
         QrZFLwPyJFMreXAq3UvlvtmsIctt4L7PWAyV6IPh5PbPFodihoAgdtxdxgKavM+fmTcb
         Kxf67X2D/E/p/OKn5eJsCMTrVRxkBlqHQ27vDbmkHj9iD0ZheNCQknZxcSPiFhOsiOhx
         6fviQqujfSRTHuz5Hh/m6Sig0E0B19275+zenGsEShHZHjEjW+8Usqqd+Fej4deZt+VU
         3K/fK7c9RM8bZkXctF1F+uVOjE3oacLA/bwZ1lF/dpHM5DIr6gA/Pbbr60ug2Rb5+MPs
         aegg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HzdG141pGIlCzVepJQHXBVjPuYXg7yVAVimwr7AdOXw=;
        fh=JoAyHAuJsBlq53QVpA5Nyks9fzkbr3ySwJClegLRzCg=;
        b=VKcsfTmmt7Y3vPpB0moITDcJ7nK7f+56Et4AlUJNePSCWg0L3+JOL8suD/gHKJBEtF
         qR0/nRkT7eFd75cElVRPMPlRShuPX9jbf/hSMVx8MhEzuKoiMoaBR0EICeAdfje6oJD2
         jeid0UO1WasSHlq/jlsS0hNkvAlp0x/ODx3lKwdqsbDKHNwif1zILsqhKDMfuobUjKKy
         x4xEFO/TIpXRBfHTNiSZbs9DK51URv9O8hMnDAAxAk8m3QR2HpgoEaOQZCD8Z7FDX+el
         aJLE88HkfwejLMj4TL4YXWnzgfV7fFUmLiTE32y1OjtAkw3Oc94CNtIu3BYtRjOv7sP+
         s9Rw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797609253; x=1798214053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HzdG141pGIlCzVepJQHXBVjPuYXg7yVAVimwr7AdOXw=;
        b=CwDn6LqHjQJGUvAbfOQOeVqQHtwjrReuSBKFqz63xr3qJ0n/EtLd0cKcVnL+jgpKve
         Jr0NyEP1oU1+nxftQN5YSpvjohB2eDks0fH8c/NCVjACQAuzYg4WTa4Qk4CKYCII/rAg
         5mejwPkKkHJpUMFko3FRszF/R6h2k98pHJRTzcy2VF8os73mnajF0qo4Hrh0s7t9q8cN
         Hli+pJIeA6lr85tWwe4WYipJe6KySIprKW8+oLyhsd96RKJBR9jnK3Bi/lvF3KgoUt+8
         /HjQXdnCreEkBeCtlPkcJ6yFi0yu+lJNfB9yso0Ppfik3OCt1IJoecfGg3mXONtA+/TX
         deBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609253; x=1798214053;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HzdG141pGIlCzVepJQHXBVjPuYXg7yVAVimwr7AdOXw=;
        b=P3g9I7AlVFq3VxhLA6vhFpxbcKjnI4t55VcKM0Y125Q6nZ4W39v23qkbg9pzY+p2AZ
         yvFDw3Fl8tFRweGodQS7whI13Y3YaB/DCR3STuWfhkcrUbmycFEYUum8rHzQZPoU1bam
         MgQNkklMMghQAx/ffeTTCfdwAgjJPDpDPX4h+5ErfOyNP8g99IY3lHs8X/CJRnSzOlav
         qSw2M5YPo2RZybOknEBZQJ4DhL+n0ymXco5aJTCRtl5GUgfOhI4pMHyX70yyqmITxG6U
         BUlxk8zBrffj+6qakL6HGuP6ovMifhvuhQC0PKnQMqoizFjasQtGJDzZujxkItfAGnaD
         DUHQ==
X-Forwarded-Encrypted: i=1; AL+hErFNfutPbwjU9FttJjLF6vaeSXkbSKsJxotmWYZwCJvPa1CT2iOX+uYJ/jg+pje7aHkUa6IbAqCWoeLDQOk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxwRrfBJXVvn/gOb7mOLJrXCbfVRnw6ydmWVCwYzrvnUXF+58X
	VN3jfzQXw81DpbvKar0CnZHgfZE3T70dS5zPIisMSfhXVA7iPH3t7ei5f2uvBxx0nmCjpi40dbn
	Pfo1hHu8S60W8TqaQoDVf1iBKkqsN5HPAflDQ3td8
X-Gm-Gg: AZFdTZelW8FdI2rvyfPoXhll0IddajsPEJML/6QlsZrmN54RKyJtMUopr08mIAohXCc
	vR8P95xrer5RwjtbENSqpA+4wDViB5Rss4tDIK/ec80eiGSEQVK9pmS+GUt+6Nxp6LAfi1rzbCx
	txbBcgRd93QyPemJ9FVa+mHx+s6vTjF67Rgz80RNIcFxj2nfXiVGt10TUqMv9zsOhEQFwrLuaCE
	Sj4YJ5ZJSNIpwRpiS50IqbEcnnVpuzaumMojsXVe+voU7qr/nFuUJgXurq3YFiFf8CQKZ0J6B2h
	sauZ1WALGajL09rHaAERamnMFuhEuf05Y/mb70NdOGBsrZB1LBuuPcmaCwIlG7I20zxMP9wiaqS
	hdTfhtvcrwNfFz5rTzDiGGtC48tg4xrisf+7xfMFkTpax7VR18Gl7jttA5PArLEOZjNSMV1vMcq
	lZsEfj5cz40eN3/FqkAiS9VdR6QcQnFgAUGl8ZOiWIl93Fn4WL
X-Received: by 2002:ac8:6112:0:b0:560:27eb:fc37 with SMTP id
 d75a77b69052e-5605c34f368mr8624681cf.19.1797609252769; Fri, 18 Dec 2026
 07:54:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214062028.1840087-1-xuanqiang.luo@linux.dev> <ayU0PZXA9siWI-gE@google.com>
In-Reply-To: <ayU0PZXA9siWI-gE@google.com>
From: Neal Cardwell <ncardwell@google.com>
Date: Fri, 18 Dec 2026 10:53:55 -0500
X-Gm-Features: Aa3M54od4vREltGFHSwmmQF2wUt1RsmQ5ulfnRQQ_Tzn_xw4tZxMJ-vDa8-gzKw
Message-ID: <CADVnQymt4qjpt+UN=aFLXwb1HHfhZkLDisFQcSkGU1XituxX_A@mail.gmail.com>
Subject: Re: [PATCH net v2 1/2] tcp: do not queue post-FIN segments in tcp_rcv_state_process()
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Xuanqiang Luo <xuanqiang.luo@linux.dev>, netdev@vger.kernel.org, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Eric Dumazet <edumazet@kernel.org>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:25=E2=80=AFAM Kuniyuki Iwashima <kuniyu@google.co=
m> wrote:
>
> On Mon, 14 Dec 2026 15:20:27 +0900, Xuanqiang Luo wrote:
> > From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> >
> > In TCP_CLOSE_WAIT, TCP_CLOSING, and TCP_LAST_ACK, a FIN has already bee=
n
> > received in order, so RCV_SHUTDOWN is set and tp->rcv_nxt has advanced
> > past it.
> >
> > tcp_rcv_state_process() currently only ignores segments with
> > !before(seq, tp->rcv_nxt) in these states and falls through to the
> > TCP_FIN_WAIT1/TCP_FIN_WAIT2 check:
> >
> >   after(end_seq - th->fin, tp->rcv_nxt)
> >
> > An overlapping segment with seq < tp->rcv_nxt whose payload ends at
> > tp->rcv_nxt and carries FIN (e.g. seq =3D=3D tp->rcv_nxt - 1, 1 byte of
> > payload and FIN, so end_seq =3D=3D tp->rcv_nxt + 1) bypasses both check=
s.
> > tcp_data_queue() then treats it as a partial overlap, queues it after
> > the FIN on sk->sk_receive_queue, and advances tp->rcv_nxt.
> >
> > Repeated segments keep queueing post-FIN skbs, leaving SIOCINQ/tcp_inq(=
)
> > non-zero after EOF and causing __tcp_close() to see unread data and sen=
d
> > an RST (LINUX_MIB_TCPABORTONCLOSE).
> >
> > Per RFC 9293 section 3.10.7.4, also ignore segments with
> > after(end_seq, tp->rcv_nxt) in these states. Pure retransmissions
> > (seq < tp->rcv_nxt and end_seq <=3D tp->rcv_nxt, such as retransmitted
> > FINs) continue to fall through to TCP_FIN_WAIT1/TCP_FIN_WAIT2, where
> > after(end_seq - th->fin, tp->rcv_nxt) is always false (given the
> > tcp_sequence() bounds), and reach tcp_data_queue() to trigger D-SACK an=
d
> > an immediate ACK.
> >
> > Note that overlapping segments carrying new payload past tp->rcv_nxt in
> > these three states previously fell through to the TCP_FIN_WAIT1/2 reset
> > path (LINUX_MIB_TCPABORTONDATA + RST), and are now ignored just like
> > seq >=3D tp->rcv_nxt segments.
> >
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://lore.kernel.org/all/sashiko-outbox-233462@kernel.org/
> > Closes: https://sashiko.dev/#/bug/linux-ddef83cf-eb5a-48d6-b4ef-687a557=
a5260
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
>
> Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>

Reviewed-by: Neal Cardwell <ncardwell@google.com>

Also looks good to the LLM I asked to review.

Thanks!
neal
