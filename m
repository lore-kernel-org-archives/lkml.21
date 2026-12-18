Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622837;
	b=rmVUtLh7MJZ75TLyHzm6fUFIs7/kyvsqRh+y9TeDt5JJfyI2xnoD1WAanOBKkgFtspEp
	 B1lDXh4YFfaolFVgvqlcRe6TjS5ARt3RPRz9bA0kxC0h4XJxudPRRecEgdK8kZbppltt2
	 8JBMQQOLdG+NVseDfdsASvE4bZq/51GEb3Q2ROVHRD5WT9g8dL6L2jtvmShyZSJXLEBpY
	 NM5tcTWndprKiQXW87bIIt3SQdIID50cgLGVygBbf96QZZoeNVj4MPTS87akTlhen19m4
	 uTT08tEThEzYHiToBkfDgMWuxKwH9lnONdOahWUtwm/cptPsdqfHDyh3zg4OMtzHlOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622837;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kC1LuPusQSUICnUYq9xIwH3ZzCN/60qzHg5tDOknQMU=;
	b=wKHV5rJ57fiM8hiHTgGzcK3+jQeL9aQFVJ8ZG1Z+o8HyZ4kh5MrkLRi+xH/yc6+b5k8e
	 N1tYtcEG9Hu3X3TPWY2X+w3M9/jHuYFUuvmZSq6jDCk3JEtfTsWsmMpgK+gsRsBfcjqJj
	 FSOWBEtE8XTDr10i/bnccTfUohPSfwpI41Z94UItQgACvu6xq4gBdjyAyv193DBCsEoif
	 UMESQznnVR/cbDkTnC/OLlNn8oBZJz4z7Eg8T26b/kmANkcZwl570AKr4lK8HpYiAB8HG
	 c64/nKAK8bCzifSB6mAIcawJH9hFNtyMCNSTXiiOjF0ooJ4JJJGo2KZ42VcrivFMypA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UfGicRjG;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="P9GKwt/V";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95247606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95247606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UfGicRjG;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=P9GKwt/V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797622835;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kC1LuPusQSUICnUYq9xIwH3ZzCN/60qzHg5tDOknQMU=;
	b=UfGicRjG2qCicqyWoj0XPvheG02/D6yuzrsX558Krn47omaH/TqrcWDg9OVl1pkpYBaDP0
	s+Ukzg0TCqt2rq3n0rPWC34lDD0DqNonn+ittkobx0piE1OK4UFbfvz+npnwnVz3c3jJ27
	NVwNPHAf+qshVaLT8VwG7aTHue9fgTM=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-691--EdITpjJNc6WXz0aT7y7RQ-1; Fri, 18 Dec 2026 19:40:33 +0000
X-MC-Unique: -EdITpjJNc6WXz0aT7y7RQ-1
X-Mimecast-MFC-AGG-ID: -EdITpjJNc6WXz0aT7y7RQ_1797622832
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c56c70ef9b8so90650466b.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797622832; x=1798227632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kC1LuPusQSUICnUYq9xIwH3ZzCN/60qzHg5tDOknQMU=;
        b=P9GKwt/VUJpMiGR7ZVfqEeNwXGy3qFobQPHUQebYIpeqzy61fqylOJuClNbbJIJluD
         SxtSd0s52U0lzuDbA/hWa+fwXtQLPImnMHR6sMwPkhR7paySzTI6ZslDa6r9gKKoY99L
         6ch5zL8vLzJNtoDJD1uUy+cPY5BQcxKfxI6/TqWlSyTSCufpbE9+evqjBmK9/djZ/bpD
         Dhrb7SeF7NI7SL8GqlSTzF0jd1jDRGM+6GjUC75c1mfi+jhRazpJ1w0zhQUE8GSICKq4
         kXAmXyT+xepozC0tzI+XAqNa2lldL9uYj8DXXugqvpG25MH1rN5UKemSghC1i4ptqqgk
         jAjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622832; x=1798227632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kC1LuPusQSUICnUYq9xIwH3ZzCN/60qzHg5tDOknQMU=;
        b=hKAg5LZ1SKlb8ASi15Hq2ofW0N5UAbq4w3ieD3aWPL8hmnTzWY5S/+j7AeyP1Pif9l
         P05Yd4TKt7hyqSgBP/ZDGi/tqN2FfY0nF8+859TeA7KwUIEi4MbHNbR/15PHQWW6bC/R
         bmtGQDX6wmNYZHkLdeOuWN/QNwv7LU607g3Z9gb6/2GaxKK/gyqxK/b6YRD/CbopQ9Au
         dKFUE8NSZwPiCzpvQuL4R2qJb4mkeOoR7CCbqvSOQ+L/uYWd3UZhD+knyexxJheIB49m
         NSrswaMMtRRbR18J9UIVumIFACCFUhGPlZgp5WW5Q0BpDBtvFW2pMUbtqf5oTd2Ya/qF
         NWUQ==
X-Forwarded-Encrypted: i=1; AL+hErGwSwPBQQmKsP9GqliCPZN4rnKnEmbxIzZ1RtN5vGt9V/t7ILzYy5pRcelgX/fsRXz16TWGpxWnkrACXOM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuakqCzgcEfqFqfLurIfmn1oak0Yt6mLfJirPL9uztMRhE9sVY
	a87aBZdFx0TI/sLXqfEj97oYwMt6FtKA7VLztuI79haeBz+fDkpkRS//HqEL3GAPLeIXiKFabOC
	Mzrpq+D2PB4M7nwE4vqvx9cFb/UWyy8267N9UgYE5tGEhcX4bv9endkvqzSW6nhAiynOlqvAFKQ
	==
X-Gm-Gg: AZFdTZfY9LgjgtMMbn3bYTR5tvca3SA4xxjh53FrXVZjB7fKQ2KMmnzh9UHVNa8Sg2G
	jO7SOWFLwqYhmtONyl+24jsSdzo6gdlwjlANMxHcoZKdWk+8ezAPpEloLEn+GW33dYymgY9Y9Ky
	ubPJARdUcSg8eODqRDInuaLL4+28wIJAvvvnsiHJ9heVNm+B0b53TJoR6rnTZcXbP8um4NC5Vh3
	ft+Sz0oW6rqNulQxWcdG0S+juWe6+DTUxS1sXr4RKxdXDhnz7pcUo4e3FbSpp9RN4BccT5ZJa/+
	YX3NCAaKyPg8ZaBU4WHZEzdnRbvxyd1SkHFB3nUylVUW4K5PiAdHrKGOPIDLagjaZCTD+EzCNg2
	5m9MI/DJ/byhAm0JomsEjALCcnbBexPpoSdzbQa21QQzF09L924CtxWI8WYQ6xcNFvBLaTh8lb1
	iY8ZiONtruR0YTZWdEVZcIzogsGBLtW1Mv4BfTZTU/vZrb4QR5lVrENanf45xjYxb3fQENxmCjG
	AKDM9jIJUBZxh7UR9926ZTVS2JoCileBtGMdDsesGoQiSp0igZ/pOITIyNF4DA=
X-Received: by 2002:a17:907:d94:b0:c55:4ffb:cd96 with SMTP id a640c23a62f3a-c56a35a1a7amr469535666b.10.1797622832380;
        Fri, 18 Dec 2026 11:40:32 -0800 (PST)
X-Received: by 2002:a17:907:d94:b0:c55:4ffb:cd96 with SMTP id a640c23a62f3a-c56a35a1a7amr469534766b.10.1797622832027;
        Fri, 18 Dec 2026 11:40:32 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e934f3sm280041866b.21.2026.12.18.11.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:40:31 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	patrick.begou@univ-grenoble-alpes.fr
Subject: Re: [PATCH v3 0/4] ceph: tell the MDS when a closed file no longer wants Fr or Fw
Date: Fri, 18 Dec 2026 19:40:29 +0000
Message-Id: <20261218194029.4056142-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216-ceph-drop-stale-wanted-v3-0-326f3996b5af@clyso.com>
References: <20261216-ceph-drop-stale-wanted-v3-0-326f3996b5af@clyso.com>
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

Hi Xiubo,

In patch 2, __kick_flushing_caps() clears CEPH_I_KICK_FLUSH and drops
i_ceph_lock before __send_cap() allocates the retry message. The send
bit only serializes senders that have already allocated a message.

Suppose an xattr flush T1 fails allocation. While its retry is still
allocating, a local chmod followed by fsync() can send T2 with only
AUTH_EXCL dirty. The MDS can ack T2 without ever seeing the xattr.
handle_cap_flush_ack() removes both entries, so fsync() can succeed.
If T1's retry allocation then fails, the next kick has no T1 to resend.

Please block newer auth-cap messages from passing a prepared flush
before dropping i_ceph_lock, both on the initial send and during a
kick. Keep them queued behind it on allocation failure until the older
flush has been queued to the connection.

Thanks,
Alex
