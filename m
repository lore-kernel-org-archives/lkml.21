Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651283;
	b=IcaApA7zmm/z5aaDI7rIIbs5g86otNVc0i4Od9X/XhjpOiymOjMaugUNiE+J7ZDl8N2D
	 dSX3SgDe3LFNxNabgghSyYdTdtqUc+rAhBjJy4wZG+LcncOr4SfJo9W35FmtbV74GjLcM
	 BQHTNJk5rrj2k+rj2EdkAGNlIK+75KOTidgKSBZxG1Xf0C0p9FzRt8KBY/FBtCXHoeraT
	 uim7KiICcjs53Z5Jwc4ynvTiZ02IGJIXsxFkc9Imi72B0rcaamd9Ighr3bRwtIjhPpc4W
	 T4LVwrfvpi1GP1LwFFY050ui+L6j9uS0OR40erSMIAQs5eiSlgDwpNRZrgZeb5HfQtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651283;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FoSQmmr728cLOFU1nJXLplo4ljeDqfVEb5VU0DbL8fU=;
	b=YjU2s7fTH+7ZViXInDIX7jFptm3juxVf9r1y3ky7LDFFMG1OnAbqzzIWCyZ9yCTz9gE1
	 al8OOoyA7zo+h74TCB4LpSWL4JXOGe/2ZwXFuqgyVBWnAT37yHz0SVhhy3hP1RmWC2iZJ
	 Q4hcuwDyi/19ddgHZ3YMLB/FzkDJn4DGxvoioo2BROJp0vhaq26o0F9Tj7VSU1DdA6bez
	 zp9vXnAo6rstCOAdFsNgZu3knr66nGnmKag1WtQ5emWUV7iKB0w+MD517nAC6iV3fn/Kt
	 OWRtWT4asCKODyNmCLU9Y4oV4peH1nfFIdE0a4eO15XV/oaIh5AGSaQGt5iIP++zlUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U4FLD0Yd;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="pCAEN/5A";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2877D606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2877D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U4FLD0Yd;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pCAEN/5A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796651283;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FoSQmmr728cLOFU1nJXLplo4ljeDqfVEb5VU0DbL8fU=;
	b=U4FLD0Yd9hHKugqJpDzk90i/eb65YYAKiML7KcEKq/E8P/2FOdIRfDCUAmtIYcgURkYFp0
	kncsH5h3kOVAaaC2u2iXR0/IsJjgCdl8EbD31kN9J5dUPRDEqGqPe68Ib3N1bXmU3dOHqn
	8DjaV7A6dJ/KXLUwXmDkS69nO9Ui9s4=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-517-Fi8QuQwcPuSFotgecSW7dw-1; Mon, 7 Dec 2026 13:48:00 +0000
X-MC-Unique: Fi8QuQwcPuSFotgecSW7dw-1
X-Mimecast-MFC-AGG-ID: Fi8QuQwcPuSFotgecSW7dw_1796651280
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a92c98adcso347475285a.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796651280; x=1797256080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FoSQmmr728cLOFU1nJXLplo4ljeDqfVEb5VU0DbL8fU=;
        b=pCAEN/5AQ3NC5vEYn54p9s4kSBgtsBDo6Z1j8kOBHjR70YchMEkM3o8JWtBnL3Ms9E
         tYgKlCQ3QUeCDZ95Yd75c+qEYrgVICoMBEewiSEj40idyoXunRgRMNKmwAJcYo+61Mkk
         mkDHlMcKt2VwMLaI+JbbCqvbeNBN6se1jQYHmU8BS6N8G8W/YGW1nB3ZikRgbNmYQX3x
         mIn1cMo5hpFgdhm67CLO0MTCFtaP7y5PY77BrWKqedQxtuuWP9uIMD0BGPYlzZSJzIfB
         mtBSMKVq0YY64SPTuiXto/5Ei+TRAKP0clr/qmDr4QRXXRtwqKmqLn74cUzyudn/dVSH
         VZ7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651280; x=1797256080;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FoSQmmr728cLOFU1nJXLplo4ljeDqfVEb5VU0DbL8fU=;
        b=mxowXL2RBdhXzkAlgD7JNTZ9IjvKcgCXzGauKssq9TGFOCJl4f6pYTx6953cnfJf8Q
         XIpFa9f0lwCgFG+40a1NH0r3zOr19XPQk4P3hQHrgQ+mAtNcLQ3HXIMprHnQr2oOFKbW
         ZIKXJ2EygyvU8GYR1udRVr86XCDqnRu8hc4yxCWkRr66e3X5RjqQ2eNJOVubrY8qFrg7
         Fyjd1KM3I7T30JFQIOcxXwLUnGptAvY4lRZDD7SZ0Lm1Ob5/VACm9OmN5D7nHcyC521v
         UZFHXl58/QWGGZHOlwUoInO/0pwKt5kqqYmasjWEyrySmx/rEhJUtBGhlzxONB4vh+nr
         aFrw==
X-Forwarded-Encrypted: i=1; AL+hErE/NpjA0m4HZEldoYo0QGN3uuZyhP/RBxOIiYDbRLZJLB/Uk8lRu27TtY02/1hT/1jLki0ay8Jwz2/FEhA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+T5TxqiBF5gh1A2whRkEZDbtyxpbi1JO5Jv5Aohd3JrAKYKjGx
	uhkT9nvWmXwarCXRfEOirMSNZt/A3t9Fg0og7In3gZdACwMjfbhp71P6RPkwkxpHXVrQW/xlliH
	kPMhtP4WI4v1/0qVw/vmY6Fhm51cVKNvpMuooB14HUbYSrz52OQDzmgU/vGCZj+OdmQ==
X-Gm-Gg: AZFdTZeiqXMQACTcAYIHobvHr7Vsl6zUsChUXSap0HmS46yFds6sbj/FNoyv4Rc+bU/
	4Xeusbc5CZPLyMgQGR8RGv82wRs/UBmvauARk7wvO+g7ae0XxgIrUb3hkwm2qihsNmYC3jRVjde
	0hSddZ9BTvbXfJ9A+itRt5aYOG8vtgZzsH//seRZl0dXvpQe5/ZfNAdRyS+IFK+O7tZBj5W2sQ6
	EEUNpK7IgqyAl7daLoozxQh5xAm0QBLICv7U9QH696Ikpvpa/Nyip9o6NLwInXi67ggVW4ekMUP
	61YBY6jWjMZaWxI489fIi21GH8cMmsWkW6qL23Qk4Qfy3WAUlo/ICiFee+jeEc/pMUcCIwUXX63
	mubelXonAkwM0qiKAkNvpQjgne4xB19UJ+nlv+qe2zT+NkitQ8IQk153RCDU2jtbnuFWKWBN7h1
	sDmMVnRJRkrkxuWzNXt+Lh7dJixe8lOQT40q08hBG84qtJkIg/9r2U96eC+Q1tfLSqLym1xPbof
	8Sy0ZmJGG+W
X-Received: by 2002:a05:620a:44cd:b0:949:82b5:402d with SMTP id af79cd13be357-94a8277abb8mr1515663485a.12.1796651279884;
        Mon, 07 Dec 2026 05:47:59 -0800 (PST)
X-Received: by 2002:a05:620a:44cd:b0:949:82b5:402d with SMTP id af79cd13be357-94a8277abb8mr1515658685a.12.1796651279265;
        Mon, 07 Dec 2026 05:47:59 -0800 (PST)
Received: from cluster.. ([13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4b93efsm926460385a.20.2026.12.07.05.47.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:47:59 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	=?utf-8?q?PATRICK_B=C3=89GOU?= <patrick.begou@univ-grenoble-alpes.fr>
Subject: Re: [PATCH 0/2] ceph: tell the MDS when a closed file no longer wants Fr or Fw
Date: Mon,  7 Dec 2026 13:47:52 +0000
Message-Id: <20261207134752.1539059-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261127-ceph-drop-stale-wanted-v1-0-763882859c5f@clyso.com>
References: <20261127-ceph-drop-stale-wanted-v1-0-763882859c5f@clyso.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Xiubo,

The wanted-only update is prepared under i_ceph_lock but sent after the
lock is dropped. A reopen can send new write wants and respond to a revoke
before the older close update is queued. If the issue sequence has not
changed, the MDS can then replace the new wants with the old reduction,
so a write can wait for caps until a later update or the renewal retry.
Please ensure an older update cannot override newer demand, including
across revoke responses.

Also, if allocating the close update fails, __prep_cap() has already
changed mds_wanted. The requeued check can then skip the update, leaving
the reader's old wants on the MDS and the other writer without buffered
caps. Please keep the update retryable after allocation failure without
losing newer wanted caps or prematurely acknowledging a revoke.
