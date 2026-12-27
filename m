Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394628;
	b=BnwEKx0ap0oC0S4PXEWvejIL2oM5yvCNQy6TTwP2et6kJRTmMUAE0WKKehwN2faTSzI2
	 7bVGymcQp5yNJgPjdbgHRU3hC//YQ5oaj+eRuUCUKPBVIlGIoKacEEj7B20L+/7SK2KaL
	 JHt5PrutuDzfunv52nLzWdK33lSjuHosnULnDZw8/4BTMAfimiCxCGFH4R5iWQTpujrq0
	 0RSO9L6sdkSOQNT19Ik35aN4nvR5lQBAxKIkt2Fm6o+TndbFAODWMS+18Up3zqpanWwzR
	 3ssFRz5ZNArTQ1X5EK2OsI+7lPS033j09yk6TNVPru9nMEtLFmbmVMHzYDqgzFrjx2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=t0otcEPM/oiatDkGZdR9tUbo2wxJE9Vnf20bYJ9WvfA=;
	b=M2g63KmtQo7jsJrnk9rzqDwVFAaO0XRF5o+FIMqmThNAQ3yB0XvbQJUgc7ectcxs1gmV
	 nUihQqs9Oq6/pBpOy4crlqGYLFAeBzHyr+GibpC8qJFCpdW+V4pzDjxfyM9b+kOnjDfM8
	 9Rv1kIM+7ylQ54V335jCjNU240mXpdrOGnZoe23ZTNpm49nlj/PstLH3I7DSfMVFUNnQR
	 9nSuBb1tJrCuPVPJEbuNFmeZ9m3hma4yMGCSHO0UB1FXuUY537n+2cDP0B6Y4livkRxc2
	 EBduqHYiFCpeR6DHSaL9V6SkF0d0H4DPV6swxdsbjgN9ck6pLjszuPYcju65/sj3Dvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cndotvGe;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF335606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF335606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cndotvGe
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ef23c94113so2993405f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:03:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394626; x=1798999426; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t0otcEPM/oiatDkGZdR9tUbo2wxJE9Vnf20bYJ9WvfA=;
        b=cndotvGe0iwX7yq56dVfQ0IJDIMZswS8D4+ibAvIhKaTUTThEyQgGOHbwbTjZmrKVl
         YpxCGi/Ht3g3iEFzGWuQn/gAgvHq25embtNj3NBQOSgzs3Vp6hFqUvO2Fr+Purq6aRhr
         +a68+8Vlmckt3mctYgL4waecfTB0Ifv1Gmph1QIBaHlbR5oSAZshTFxHjaGO7pFyLCAg
         tApqTF3lrYVCcLkm3XFO4VlpChbzW5J0nbHIczcvshuCk6yMkO/sSAg61Buqd70jtGVa
         ufY9hSKZPnM/TiA7wrBS/KvSSBui3FXyhz0CSF3gCwcsMk775dyMhXOLlRW+LjW7YWDi
         Zg8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394626; x=1798999426;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t0otcEPM/oiatDkGZdR9tUbo2wxJE9Vnf20bYJ9WvfA=;
        b=acFEc1W2RapcJ9SgrAI99N+LZWxJ9G+PNyd7TOSlfJwtEb/IdSlx2aQnVOlUgCoQmn
         GwVAJpCbgixdwRn2twQLqNG1G/443oJ0VRiFEcRJ44fZqrdXnLh8H6mWdKj9AE6S4v0j
         ry2oqWMSV0RWbXBGTTB5H5B4ahVLk1UAtPjvhGGfzEui4s4c92cpNgAEbzNNTFcZ6K4X
         wop90QAMTHhNztmRykGlhfOo0jUyZZKFtYK5XUMlxSVxy23rEmkw6C711eEJQnvs8pSO
         y6J+q9PBS0uUEnieLqEUMCJPGTK1CHNTVNyTXd3SUaj34fSCF+wIVhRMI1/AT8dRVJU9
         Sr/Q==
X-Gm-Message-State: AB4q+uEVVAeJOjNZMFGwa28oEW3t4GJ0dEKtdsOPRn3LuP67N60av6jW
	FTY3PKAkRJc7x1cEXW29PfFKK5orVrrzreutkzP2qBnrXhtHH2DRH6Fa
X-Gm-Gg: AZFdTZfnGHBfY3axGBA6fIrWgxzm9L4P455/E+d5CQOKtM6U+eTw+f3dbYYCOPAxjII
	98yYL2HhMEDBExE7VIAu+pF6HzvptXTg6iD/wYW5Whh56QLLFQn+fUnBH3z4YTFqA7oqX+szPSq
	xEvHxBstgUah1y14c2GNxSj1KgZIAoHaLnyJfAGKc5JI1D+sR5mVFoBBH8TZZ0dSHo7U/t/4Bmi
	6PSE1Z2bwhwBJ1kHn2X54u9C8m2kyzlewuXPRjWVJ4b8xBdzzpJOGyIqKDvJhP4+M8BLGcsbDd9
	DcZ9HBRPu1d9KipOuAIruaAPRfeKACy9KnGObrmm92r+lkt1dDMwh7Gj8BzzUImvrc1OjdH3SNO
	AuC9IRDbT7yoPBY46albZTZ69qQQh7aEP4OvAgL9vvoMD0I0B9H+vxSz9pcvHkLVO2OSqI6t0r/
	0NqbuD59RCkk2/iXDungiKib0DhA3JyFnxEsuGfPW+9vwtqYWth5ltNa3TFNAV1KuBc5d9APjLo
	3d4AvTvp7zUhBG9OJPFWD2ohFuUIerBEnN8HIwU8LLw4Q9SXULHuX+Tiuzb0XVsbrDdZuuFlOtu
	QFdGLkc/xrkCsoK2dbOSdN9uM2CbCqLWg/aUt1aJDH489jiC
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr280735095e9.0.1798394625959;
        Sun, 27 Dec 2026 10:03:45 -0800 (PST)
Received: from fedora ([2a0e:424:1894:0:1f95:4ca9:4558:4644])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm353897325e9.2.2026.12.27.10.03.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:03:45 -0800 (PST)
From: Alessio Maroni <alessiomaroni0@gmail.com>
To: yury.norov@gmail.com,
	akpm@linux-foundation.org,
	david@kernel.org,
	mst@redhat.com,
	jasowang@redhat.com,
	eperezma@redhat.com
Cc: linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	Alessio Maroni <alessiomaroni0@gmail.com>
Subject: [PATCH v6 0/2] bitmap: add bitmap_empty_from() and bitmap_full_from()
Date: Sun, 27 Dec 2026 19:03:42 +0100
Message-ID: <20261227180344.65232-1-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Add bitmap_empty_from() and bitmap_full_from() to check whether all
bits in a bitmap region are clear or set. Use these helpers in
virtio-mem to replace open-coded bit-search checks.

Changes in v6:
- Route start >= end through the find-bit helpers.
- Remove tests for empty intervals.

Alessio Maroni (2):
  bitmap: add bitmap_empty_from() and bitmap_full_from()
  virtio-mem: use bitmap_empty_from() and bitmap_full_from()

 drivers/virtio/virtio_mem.c | 11 +----
 include/linux/bitmap.h      | 39 ++++++++++++++++
 lib/test_bitmap.c           | 92 +++++++++++++++++++++++++++++++++++++
 3 files changed, 133 insertions(+), 9 deletions(-)

-- 
2.98.0

