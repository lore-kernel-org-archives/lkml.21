Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651686;
	b=R+ITiG23iyEP8U2TLDAZPbTHjTSw+q5Dvi4ihV00OoKhZCVw8PW3StVkR3fO/Vh08V3o
	 CZtUMYIGZDORk3VLM80jPCPlKj1KOhNKiVZrq4e9ZiQetURhOr/mTfHtTuHq5S9OtGTzK
	 obo2S6T99xGLnZLlA4DsGFkhMMBk+6Vfq2ArfHBMp7H2j5osx08nS1aB6/e7MclCh5qmF
	 8Klxdr8M+d/jdVK2nhB3tfWzF+yUnfDmg7RemS9BjWhmfzCXS0P4akZWZxhQ8bxIdTScf
	 5KvDdN9PmWf6+uVdqGAz7iLcO4HTIA3NQGX7wI3zkkPWvGclWnbHxUzaAo+ihdXYrag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Il6KY2aXY3fdZW1UGVlSatG1HLoj8nkTAO7pECK2bGA=;
	b=F0w4pDDI8nKBSKZi8bmlToIw3v0PbbMCYCoFC8AXOOfAu5F8bmhHD5HUjU9wDyIYVmnN
	 08HuM38O2nrY7Q9Duo421uhz7z8xmWehR2KCFWOodXhRKFlamFusrCUvxm9hYZ+xatMtT
	 tj7P0wZBDhUSLa8AGz5hZNkicMK3PKfUUUk5OzfScjZ2sdIUUVaj0FEuMuHhr/UV4eVlG
	 dXfAZo/ibvW6f/WCJJD7SnjBfCuL8oJJ7Qr+c2FN3UlUufD+gIhitC1zOAHuD2BFz8oHS
	 XkRrN1mEcruBg5vGy1XmCyXeWh2KGsNIrfUKdmTWNAjToOF7SRtrvb1T7QzftculpNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tl7gCuPr;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D70606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D70606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tl7gCuPr
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so3003418a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651685; x=1799256485; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Il6KY2aXY3fdZW1UGVlSatG1HLoj8nkTAO7pECK2bGA=;
        b=Tl7gCuPrmBsbda0gGSQEZf3aUmlR5jylsK5wZoKdjDoiIqivnDtM6n6TPpF65wmay2
         +pnyJJVGN4wj3QzVwRLTG2w7L+RoDmlmUOdDz32I4SJrh4jobaQUHCEDbR7wyUaLnidv
         qrgTeQYii4/5vxsgDZQGtvwTbbx6CPgv66VQZbeWoQGq+qEG3iYKLWGSUWquIa/VjeFj
         1Q8ZBkGIKoqbTWVdnXwaJlus3mhlpwvSF1zKTpdeI8BOJMCyYi3hVrxftHDNHpKfyeBh
         KH5Vte6GQVa5beI4zKOh5ye0uHFBIPDYQvA9KgJaTGluPagYGna5SHE2kwK5EjZwB4Xu
         7ZGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651685; x=1799256485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Il6KY2aXY3fdZW1UGVlSatG1HLoj8nkTAO7pECK2bGA=;
        b=ttm4rfxmAdWhCuZrho0Vxlsrz4GrLStRRl4VBi6l8N4rIqFZnP+SmVLwpilNJqxZ1V
         ZbnKSRpzyxrALqXW01e7P4aeISSFaxRl30fuWJN7zGNOCuJt6nuSOxBARNzSwruqvJis
         JOjKG0oDEFquNS3yH8GYki1/DpBPI3Too4PKnCDjEoYPuXvzZLQP53t255y6c+GAz/VV
         //T+nuDTV4DcTBI6n1vZ6/ew4LHYaQ37SMIAZiN1jsgqknhfbMu5Z32ZkQag0imkuG33
         amJ1cNB1ApwAfPRKsQUKXAsbGtCGDhzWbUuD2R16EIkuSI9YVzP/WhkFTBFp/C8HYgWF
         Afdg==
X-Forwarded-Encrypted: i=1; AL+hErFiEbVmk3VP9Tcewo/0GJ+stDoUJZayW5MKpgVefHV3RHW0bb/Ngx3gxDetp0qtLBtjziSv8QizKQbQ5xU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFK/rIlDQ0XnA3Vka74TUd2zxXq+PTKzXamFslhmlgV0OZw+GxD
	Taw/T7gag5m8kGgKHGGqfs9cyp8FjclDFePXWZ6LEz8oAzqH9kehsZScgSZiD/cgtsU=
X-Gm-Gg: AZFdTZcpFXYPWqhF04pCLqr8RVzmil/iOVaHowoK6gRnciIoVIOUPo91qScM51OnIF3
	tShUms4O0+fKtgFjgt5aCdyl8AZHxPgzA/jl+wKeZCndV4nPYFvdaGl+kb/OFXFiOFKe8NNWOli
	dr+6ngiGYNs+q93pJ00UIIzmJiMtzQ8beSByWqLM2j1YESQ8DAli9IxZnjTkZWp/llHaYNXnOyR
	dQdudR+lhgdddbfr42a+UTgXO+a2LU01xLvDZ87N4Hua2CyYsvJXkKLVSxSDVE6RgRjdptlXU5k
	l3B6EQoC7sOiEznqeQuL/TIZqQul4WGFOuMAqjyz10juUmXFRL1aFLIhlnupMvzq4OpR/QSangP
	t91DLfk+irWyUJ85ZnOTeifrKWkUFh31R1uNlP26KpnG2NcPTgqh04Ma5cAp7wMt9BN1p3/tlG0
	/JJnEbi/AaQSDyRvV2Q8eAc3iu/4C3EV6CcCLhgoolziA4c8mpkfUwQ17SE65p9tW+I4hWwIJSg
	KqIMGYRNSwPpEQFJIcl0oLvRBcKN7xmO/94nNfX04w7/64XfEzaGWNJkfgIYjO2x6EUfDkIRDYS
	c91I2Z/Xhye8eUHQ2v4Pycf642rZ1a7OKrP7tBe9J9B0U7572+8B
X-Received: by 2002:a17:90b:4b89:b0:3bb:aac9:f8ad with SMTP id 98e67ed59e1d1-3bbbaf8e6admr21757249a91.7.1798651685017;
        Wed, 30 Dec 2026 09:28:05 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcdd41d7d7sm6853644a91.16.2026.12.30.09.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:28:04 -0800 (PST)
From: Abdul Wasey <w453y.me@gmail.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	linux-sctp@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>
Subject: [PATCH net v2 1/2] sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed
Date: Wed, 30 Dec 2026 17:27:51 +0000
Message-ID: <20261230172752.26618-2-w453y.me@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230172752.26618-1-w453y.me@gmail.com>
References: <20261230172752.26618-1-w453y.me@gmail.com>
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

When a peer restarts an association whose socket has been closed,
sctp_sf_do_dupcook_a() starts the shutdown again, so that the
association doesn't go back to ESTABLISHED with nobody to use it. But
this is only done in SHUTDOWN-PENDING and SHUTDOWN-SENT states.

In SHUTDOWN-RECEIVED state, e.g. if the peer's SHUTDOWN came while some
data was still not acknowledged, the association is moved to
ESTABLISHED: the peer can connect to a closed socket, and the
association stays there as long as the peer keeps it. The socket is then
released in the wrong state:

  IPv4: Attempt to release TCP socket in state 8 000000004656e14f

Start the shutdown in this state too. The state of a TCP-style socket is
not enough here: the peer's SHUTDOWN moves it to CLOSING, even if it has
not been closed. Check sk_shutdown as well for these.

Fixes: bdf6fa52f01b ("sctp: handle association restarts when the socket is closed.")
Cc: stable@vger.kernel.org
Signed-off-by: Abdul Wasey <w453y.me@gmail.com>
---
 net/sctp/sm_statefuns.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
index a8ec7f9753..141bfd78cc 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -1985,12 +1985,16 @@ static enum sctp_disposition sctp_sf_do_dupcook_a(
 
 	sctp_add_cmd_sf(commands, SCTP_CMD_EVENT_ULP, SCTP_ULPEVENT(ev));
 	if ((sctp_state(asoc, SHUTDOWN_PENDING) ||
-	     sctp_state(asoc, SHUTDOWN_SENT)) &&
+	     sctp_state(asoc, SHUTDOWN_SENT) ||
+	     (sctp_state(asoc, SHUTDOWN_RECEIVED) &&
+	      (!sctp_style(asoc->base.sk, TCP) ||
+	       asoc->base.sk->sk_shutdown & SEND_SHUTDOWN))) &&
 	    (sctp_sstate(asoc->base.sk, CLOSING) ||
 	     sock_flag(asoc->base.sk, SOCK_DEAD))) {
 		/* If the socket has been closed by user, don't
 		 * transition to ESTABLISHED. Instead trigger SHUTDOWN
-		 * bundled with COOKIE_ACK.
+		 * bundled with COOKIE_ACK. The peer's SHUTDOWN moves a
+		 * TCP-style socket to CLOSING too: check sk_shutdown.
 		 */
 		sctp_add_cmd_sf(commands, SCTP_CMD_REPLY, SCTP_CHUNK(repl));
 		return sctp_sf_do_9_2_start_shutdown(net, ep, asoc,
-- 
2.53.0

