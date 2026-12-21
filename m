Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839583;
	b=3eqZZVcA58xDTkEbTy2e5UduxgRkw0uTITggHpp0PeyqbCN1mJ1ogtKTdmYQxWVscWQk
	 j7GPtHtzUc50qDDoZPMRa1OvIB+E7BG13emP7M9zYJ60Krq2PjS2sI5Y3pVXJX8x6wHDZ
	 TIf6wfCpVP6sFRyqSxBeoKWY9iUx4aWCrsSaktCqFWVBmS/ttgglLbgfOs8FcGuqxRuuy
	 NhvGgwPPLERLa6hxfAc/r/JkXn9h4Abia5Xu6TrYyihndK2dT5sBhcRTFRurGEkuqeeqC
	 BTZfAJgw2okOX4inTr7rW3BhEzF4DZnnUopztEsqwSBHYUj7+zMa2uHJqgTMGDv/ctw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SCCYXKpH7WF6M4cYsJlv0dP8Asy0I5evDJ9zXJ/4MWQ=;
	b=p6dU0Jly3xS8JkBYbqY+kOHXgu7ArSOHMqgZkEw0TFObhGJf29F3Y+SAAB3XseRxFzYK
	 tHBp8WWyhHcOcSg1k34KAngOpsi6jsCjPMrwfMS+ss+5oAZ79p6d2sJyc98XArNQugAt0
	 72bR329UXwdJhi8lImHQkuaDEgR70+s+KNoM4NWPpp/ft3iX/jHEiW7Ll9KutbhkWsss0
	 kN7R7G7WuN9zrHhmDYnmpVIE/08KMQBk413f4x/IQ8c3SlKdKw/E8EchrGPYAlMXs47N/
	 L4CzoIsVjf2Zla4WMllX5zt6r+9dCiICQHT8KQyhiotnk2hDFEFaqv5OwVOy9Jh74Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=SC3soALQ;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A796073337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2A796073337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=SC3soALQ
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso471421f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839581; x=1798444381; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCCYXKpH7WF6M4cYsJlv0dP8Asy0I5evDJ9zXJ/4MWQ=;
        b=SC3soALQt4P2gN77g2u7On9LJS0I2ukv/+YDM5sZwRU1RP/cVwA8jpmhdmzxqz1idy
         5q41ZEf9Ik51TTQHVVoAimnSf57PA+yloQ7aqhYg5amAg/wXv2BMVr0OJxWGv1NBjQM1
         vJt+khQjZHRU3cPKIMm+5QJQguHUolJcAj2WctgbCYXRKThfgIuuzF4W0EVhT40bnhoY
         P5wBeUiuWmB8QBuQ0lTzzpFaEiMyBY38lH8TSU2PRpNBTneaKZMGwSmA6W/DRHBIRe6L
         kMvVFf455wicl542WAa74sgih2Okcc7rYl6sU4EVHEhPpju7+nZ0hwnbN5/VDWBNXRbb
         lpvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839581; x=1798444381;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCCYXKpH7WF6M4cYsJlv0dP8Asy0I5evDJ9zXJ/4MWQ=;
        b=PDjQMcbXApjT/xE2gmgzkpF/JtF8pvTl0OjGgFkNdXjadHH1aB25YxhwhhgdnByuXp
         40Iwy7zh9j/4JFUM6yLyAffR74WMXLJrS+2a0GTdjQc/IAms0GrVgjM5WBRZ9CpF5xfk
         OZgBC/CVz+Kwjd3DmvuYSRWI3l9uPBijgsKNng2HWbIAU2zLG1eiJ8iJ7g5JDUQJe1TP
         yJ3OtcGG76xALoEnw/v3azpHgD1jZlbNBOXbpA9+ruM0OoL9CTopomgfaL8tgGUQNiSK
         CNMCTxbLDi5am7vIiP2Qu7edDCr2uKOLw1hZBED63FfG1/qiinQWGoqHQmoHEsURKB7h
         xQcg==
X-Forwarded-Encrypted: i=1; AL+hErHDWUUbdUc81iCI4SIgAkf8k1+N5BsAuDaGInI7PERDeZg68dC9e3oL46qtqWIp6IOv0Sai5veyyUScZr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfCACKiEf+Yce3FoRZc3UKbWpZLvP85HM6QXPt3IsesCBzH07B
	FB2cEiMmjIjyw1bQtNdiSYBVEK8DKZ67uacQTwa3WjONUFknqHbE3wrsGaZCXA45pwYWJj6sVnn
	09zHhpRA=
X-Gm-Gg: AZFdTZcQxfKic+16UhCtmdeIcRkpbNlGM66vQH6B1TAp7XI5fVG5YDNmdlAUbLLnynl
	NKekg9RWYZeh1z7hJ1+gpVTm42LBV9DLMnyz6pqpHsU2qqA7/pT3PiK5lUKaQtAzPvOJRDyYmr6
	h+7ZjoJdyxuwBNAQF9ygep7uXYOM2K2G+gU7wI5SZZZPh0yyaGuL27WEnslSSoAZEUIw03vGlEX
	K8f/yOWWwCL1NIOn3/8KIcGR6BNQSI70VWIYNazfO7CE9EKSUlRUaFaBelSoRsFjjpk01yVxm8c
	tkqesT2F/cc9WP6pxoyKqYGEer5u+cyMPbQaSoQIPBtr6u/Gq/3v/VAQahQ4zyaweiBcZNJExyG
	xThyl6ltuVG5ActmFQXNJl4Uzj4zGXoeQgLRrV1zl3mf2I5AvAaSPMGjoOmpjdX06lqBeRWjXzC
	Nad8RP07ynUr9WpbBevM/8Buf898WvjruzWtyY+1Mng9NFUZqGflBqy0Cs/g0/rDnG/2jZmaBdK
	V8c22Fj2uW0PNd0HUmI/HfO6/sVrVWTPEvyY0bhr9spK48tyyUSPwe/rAVk9YTIfJ3mNTJwTGOt
	cvgupzBsBiVAcjU0/xh8n7v6FM+DIWV635YvaQtVyJ8c29M6DxFmKKTo/PygqFXOHdvrz0c0zQO
	2/Ll5LNBU3lvgFUklBoolwBUQN+s0KqG0oz96qAOhK6ny/ZoOpw==
X-Received: by 2002:a5d:5d85:0:b0:4bc:38c7:aad6 with SMTP id ffacd0b85a97d-4eef748167emr10248727f8f.36.1797839581112;
        Sun, 20 Dec 2026 23:53:01 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:00 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 50/64] ceph: reset r_attempts only for the requests of the cleaned up session
Date: Mon, 21 Dec 2026 08:51:55 +0100
Message-ID: <20261221075220.308494-51-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

cleanup_session_requests() resets r_attempts of all requests of the
MDS rank, but a replacement session for the same rank may have been
registered meanwhile: handle_session() unregisters the session before
cleaning up its requests.  The requests already sent on the new
session are then sent again by kick_requests().

Reset only the requests of the session that is cleaned up.

Fixes: 1c841a96b5f3 ("ceph: cleanup unsafe requests when reconnecting is denied")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 19dc0cb1941a..bc29fb8e62c7 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1995,8 +1995,7 @@ static void cleanup_session_requests(struct ceph_mds_client *mdsc,
 	while (p) {
 		req = rb_entry(p, struct ceph_mds_request, r_node);
 		p = rb_next(p);
-		if (req->r_session &&
-		    req->r_session->s_mds == session->s_mds)
+		if (req->r_session == session)
 			req->r_attempts = 0;
 	}
 	mutex_unlock(&mdsc->mutex);
-- 
2.53.0

