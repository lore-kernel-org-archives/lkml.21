Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596736;
	b=5gvf6epHZLy3LD1cOPD0IonaEd8fYtzEZRjDNkCpVXufchy/KX3WEmOLSAX9Kup6Lgvr
	 jwihm+ITsVOS6p6DTGKMKG1Tlvgk+oxSIMw6/liNRbfn5HUWSDPlqy0gNsLqa22lzVI9Y
	 FNT5jbDDaMYikjfeSISmSKD0GGwc0SOq5sNI4EIstj/ce98hpYWN5f/2hbz3d/wR6s6tO
	 Sl2aGthQ7qXBWhlbYltzBz1kJJkdwYfqBF9ngpfEzxXZE6mWs9hf3fP8e3rpctuxxLaBD
	 sLAtwXB1dXDVnYPlBvrz3uJYFwa2ax4QuZ4z3aFoM1cH3n4Mys7SDdMeiNn9lQlNe3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YCSUoQqxYx5ZA07h1eymJNo9pQW9s4X4wDKTP7k34zI=;
	b=y+TNy5/M7ef/n+PtQ/ycP4nsfTJWLbBUUIIlD/+74j4FGe0VMsi5x2K6ua6XyAXeQu/e
	 6MovifqjlgiFXckEQeKTy/82TcKJ6oag+C9ME+HUImfu3FCCaz8DuugqR8Qcal3gbpd2A
	 aOLhgHokdDmwf1mmT0zN+XzEyBhNgdLKVE54mPta3BJUCnxkdV7QroCI1SQAZKEUtD2Tk
	 BUdL/7Y0caZXJArl9sg3GEmc6bId9jQ8gzh8/Gtpb8AB29Vd5bgzBy4UbjXjcToE8CaAU
	 eGJbdC4cYZ/unZyrdzWVl6yk6YG85ioMdHz9kv8wl+3k2dBbIGympvxQloIS/s++Zdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=RXErMbbD;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9ABF606A682
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9ABF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=RXErMbbD
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ed488691d9so459028f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596734; x=1798201534; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YCSUoQqxYx5ZA07h1eymJNo9pQW9s4X4wDKTP7k34zI=;
        b=RXErMbbDhZXNQvfMtn1g7Ysxlhpsm4RSEqorRAbHR1xD7eoB0Ea7Vqp23jf77ODVtk
         TZpsbwdpMf0bTzHYOCWRUSqH3KWmOY49y0AMlaPeQ6wdztmHlsC8enrGCX4VQCyvi1jr
         Ke7HXIneKgAJ26BK5X7JpKdGAAjIeYMfQlIpBlTKUvx4kRBfB59KCB0AqkCfgiqw0Jvs
         2Bb0FQuGFZRg8vlD8j2qmyxklpB5FK6B9mXXhhAi0WmF1dSfc7+SuHMt4kNinUC/64Bq
         PLbST3YENFWy2uxA9sTkcOWxoaBRVasmv6fzXz48AYZcngT92voyWT0o0Kf1RciKPO8v
         6Qmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596734; x=1798201534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YCSUoQqxYx5ZA07h1eymJNo9pQW9s4X4wDKTP7k34zI=;
        b=Yh616Dvfezb4HlW8CCZYiisoLeq5su2FrO2FeLQEQWf1SNfulnwmwrOZB+PZ9TjCNf
         yafBDjKZ6C5j1gyYMqB8ETkNMrnoJnY1xom5Dfj3VcEC3Ps+gFNvEjvehSsNGSdXucM3
         o2By/xybAy57WQlcjOM0lJgo7Ap1TKf2aheCha+3cFD/Z8NMlUZ5Q0PDltbxaqegxJIo
         YTWhxd+Ev7fq3z04mWiG9eOgCjrL+9opoZoy181zltDhjg5tjrxWtNN6ImizzMz5WAEw
         O5VA4gU6kznekMtvbEaaQmxv3zJa+dmT83an3t2c58fLFQV28fD0agn3Hjc1UcwiMezG
         q/tA==
X-Forwarded-Encrypted: i=1; AL+hErHjmeCAUy186lgn9VFP3chMR9kpDrxRHbbs8xfzhWkSstNHdR9E25FmxzVUlXuVIVUBt2YdMO2seKc39As=@vger.kernel.org
X-Gm-Message-State: AB4q+uElB3AHpw6fFG9iKd4GnqPf0ayXhkZMbw31zDexk+bx3/lOcFad
	gWbW35I+RNXywVpvEfxxqqJphg7+IFV3FqXfTvdTkgFdI3Xrg4uSKzXgh51i9AuzCbM=
X-Gm-Gg: AZFdTZffxmEQ0BlQDYyQB9SEeyo7tb69v7DU7dt0HALCYH5kMj48kAfdASp2tEYEfJ5
	Hv4B2d+/gc0WsVUJH0pz5TJy5S51jtyYSLOAvIiNVrJrKyL/SX0VOKeHIenMy+qZSNxd3syQ2nM
	N/EwHnWXM/lvhxWXUsqyPBONldkX5+Bba8JlJz+fSzmcEs0k0ZEtclPh7tvV3i+oHl85acVIAkZ
	g5OgTme0IUomWBcvq1RaUUkLfZp2JLJ1Wd8hoaN/0U5C39uFePkrRgiRNvQWA8rvSG8/C6qlR8y
	W+BFP3biEP3PluvSRgQjEVTEWPX5pPsUDFQsFR2lkTFuOkcBzYPTG4Y2h+YKtwvzxrn3aLhlad8
	1Xwk0bQiZo3swgm5jgcWmAfA24BPmeqNQn3fDUyRJGXzl15nUi8xOV0hzfhqVi0E53LiosPYOaU
	5gLoYDls+QQLqotij46uoj8VTIpfhInLDs0BFYGziVXz55eGnJOibZH9/0FiRJDr1WDig+KmbPA
	/02mbUuzoziFzPuJmYHgNmsAHMRwq9O/6MB/UKIGLeliS9URW//3R73UidMTSgurlTpuuAMO0Pe
	DteATW8Gvbl+avzbzfW0eEtsGHSiCjPhfnxAV11AaaTMr5DT333B6jqZBJBja88BzrYKLjBPcbC
	kiucXUDPoraDmPg8PC43A/BakiP3+/S1Y45fA8xMGyidKZr2dmAk=
X-Received: by 2002:a05:600c:83c8:b0:4bc:38f2:7019 with SMTP id 5b1f17b1804b1-4bd9df4b3d9mr79122175e9.3.1797596734189;
        Fri, 18 Dec 2026 04:25:34 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:33 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v5 01/51] ceph: assert mdsc->mutex in __verify_registered_session()
Date: Fri, 18 Dec 2026 13:24:35 +0100
Message-ID: <20261218122526.3429257-2-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

Its callers must hold mdsc->mutex, and this series adds several.  Let
lockdep check that.

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3a208accd422..1e704151c675 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1091,6 +1091,8 @@ static bool __have_session(struct ceph_mds_client *mdsc, int mds)
 static int __verify_registered_session(struct ceph_mds_client *mdsc,
 				       struct ceph_mds_session *s)
 {
+	lockdep_assert_held(&mdsc->mutex);
+
 	if (s->s_mds >= mdsc->max_sessions ||
 	    mdsc->sessions[s->s_mds] != s)
 		return -ENOENT;
-- 
2.53.0

