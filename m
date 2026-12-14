Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257022;
	b=rJTQwaGghF4+uZz/G8QHSsOjpiBr84dn+ivmTONk3RHn4VrMtKFJ3E71UZjIRCG0DSUr
	 nE6I0jTKEPGsMpnLopL/xI4hg0NGQSmyEsqWJGt1wBAMy/lBGNCnIBc49v+W/DkHW0voy
	 LqiYxBtMRYySS1SELWTStiqhhT261hnaU0lcgjQt+mkQtXZbSgLEsJ0vAi06iiI3sju6j
	 8YsrvTwaaaJpCo8oj7u/2kyU9xNGkBBaFcrtbk1BE3CSgEiZVbbZ6gUwoS5tdb50bThuP
	 GjkkZp44gcmCba5ihapwatr7U/N+RcOR6wWLxP4s9whajrk52hwnVzIi6Q7l1tIErLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257022;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Mailer:X-Mutt-Fcc;
	bh=bl02VcFNKUqZKbL/a48JufB9BPh7X8MKnoj+8oAOJGY=;
	b=kALiWCghyPnqZ+z7xM/lyEXwpWQzxd6jjYcXhSzM6wVXAtWDF4N7eyJ9bUaGLL1mBfQe
	 LVzvgGyTE7pUTB76BoCs3gVH63p3R4fIbXJMEaLlwdG1fa+7WcFd6jPRUKRmfqw8EzzWl
	 Yxydk6qF+NIf3srPaNJAYy4fjDenOM5z8r8NCBImoIH3bTxo63lKRfnwtHlKYSXlVxjDs
	 0DgaHE1yXmS3lpPRvKhsBTX0LC+BsZXegxWXDf8tKojJdFPEZCDzMSIrcbNyuLLuOaz29
	 jCM33gwl0HOwXz1ZqSP+tPbTkp7N/g8FcHN3twKZdyGjEd01ltoyZY517NUS6Aq0cLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D0al541O;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=eakKwgD9;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B23606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1B23606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D0al541O;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=eakKwgD9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797257020;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bl02VcFNKUqZKbL/a48JufB9BPh7X8MKnoj+8oAOJGY=;
	b=D0al541OinODI64HuIBn28J25nSZ1z9Mp3nVCvg8qugTpN5+OSfkv9BFZ7yC6cQuwu9all
	HonwR5E90wC0ekHGxxfwuB7Kibn47r7ThHN3yzuf1iPlGFGEwBQgWMWTqKJpUUw/zcdt+Q
	KFsXfkpsqDHMBz+DO8hVwjNYSoFuAIM=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-586-e9CknzOEPl26KbrF1GKLYQ-1; Mon, 14 Dec 2026 14:03:38 +0000
X-MC-Unique: e9CknzOEPl26KbrF1GKLYQ-1
X-Mimecast-MFC-AGG-ID: e9CknzOEPl26KbrF1GKLYQ_1797257017
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc2ca01c9dso20988385e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797257017; x=1797861817; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bl02VcFNKUqZKbL/a48JufB9BPh7X8MKnoj+8oAOJGY=;
        b=eakKwgD9E4JPrMLWxEFwk9tzIq7cGibkUhXai6uU2ZxEvZV32YLnXFDqMqNJPCJFG+
         1SBCUE6nnfdy9rr7iazEe30Wbg1oRPuQKUWeYc42xw+xz2UiQcZnN4/NpjoWiXd2KS0I
         dU3HpItef7pH3gg/I5JcUcmL1WWShYyX8DaevT4Qng/C05tCuUZZNijYH7aYRHHFkEFe
         zcDjSdZbL1w+truCuIdhoBjIJZejTOWZCNP/zZ0oMmBrlsTgbCxOckMZRjWjav2JBPaL
         fUcx8oEV+e1g0yGnXEF3TSOo+D6TzAcLGrPEs0WaXBvooA931amz1Srr5yuffGayeSRy
         ETSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257017; x=1797861817;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bl02VcFNKUqZKbL/a48JufB9BPh7X8MKnoj+8oAOJGY=;
        b=wVvXeMK95SZkJSaFbfh6pF8848jBZpEgejiOJsl/ChsrlLmS5Z5AAE2VKGPZk+G68C
         TxKz4CQsEZ9rPrxtCXQuxcJBO0vAOT4HxxNTWWMMY2s2J5grJqdiZlWB1I7tXuKF5IOh
         GCO9tlqTDa2tRN1pW2vjQgwlss1QDZtleypEhnCR7HrFrVLQHeMxAtBsVd45u/l5xtz4
         gkuCS8BknGbeeIqNNy1yg9xeNCUbPyi6HMXuOOJ0a1M35cif48GMCiZnTwWIKNEUYGlC
         4V5f81UDKEGcv4AI5bxuXWlOOx2yli0VJ+QczvqBYLjEobRBzk7HgAvNy6VHXZ5gGSEt
         6rlw==
X-Gm-Message-State: APuU4Z/CW0jPNlbvzkoq+FgJkFhC4ZE4Mm7x6QtgmcLYdrgyIgcsY3mJ
	QUXnZCRP1tpYSw+wXGQd2Obicp5X3fwI5p1ZqFO2TFT2BQGge+oYmOdXNrHjpuY19+gKxX6ulxG
	TZ9X01QMcOVdc49otzAc/gZJrxztHe00Z+kDraQ6F96jciq6IkCZO1QjmVDbvneK9OFmWaJCgGt
	wsCefOJmc+Zg+EwYHsWKX737QSlFmtjs3XdHpnyspKxes=
X-Gm-Gg: AZFdTZcE1Tdfi852TcT5mFy819wzhNTlagv3aaOtAhvCOR7RzPTmg7Wni1S+pNY3QO/
	+0XA5TDHhxKFOtBGvTE88sY92p96Snh5SzvcyXRrtc9N9A6yV2sn08wp21zJhFaz5QMOSL1rDnw
	/3LtpA6LFgK2X3bedsoYIbGb4bxn4pT7nVlvYXGQk6mXrU7HbpkOuIkxGj9AFKuWaJDjbdV0K6R
	Dk2ZbQ2huapuUclEaWjArYJ62rwnFUrhHuKoa/IyJZ//eKTUr7D2guLicuL26jMWXbnHSIK4/M7
	LO0k5QlB0hWIc8qafUnu+OIDwQycLEdlVsLO/SokxXxQ8FxuUI9RJISrNVBOroWeDF9wR+UiJku
	GjvIS6cYSkDzTXHQuhWeGgCvosquDwWCsZwaIvAC6gw==
X-Received: by 2002:a05:600c:620c:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bc368bd1b1mr96252645e9.22.1797257017170;
        Mon, 14 Dec 2026 06:03:37 -0800 (PST)
X-Received: by 2002:a05:600c:620c:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bc368bd1b1mr96251955e9.22.1797257016595;
        Mon, 14 Dec 2026 06:03:36 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aebf83sm253099305e9.4.2026.12.14.06.03.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:33 -0800 (PST)
Date: Mon, 14 Dec 2026 09:03:30 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Jason Wang <jasowang@redhat.com>,
	Andrea Arcangeli <aarcange@redhat.com>, Dev Jain <dev.jain@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	Gregory Price <gourry@gourry.net>,
	"Huang, Ying" <ying.huang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Magnus Lindholm <linmag7@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Miaohe Lin <linmiaohe@huawei.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, virtualization@lists.linux.dev,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>
Subject: [PATCH v12 11/11] mm: page_reporting: add flush parameter
Message-ID: <0c63d47c27e29b21b3511d7c516437a2fda517ab.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent

Add a write-only module parameter named "flush" that triggers immediate
page reporting. Accept only the numeric value 1, request reporting and
flush the delayed work once. Userspace can repeat the write to request
more immediate reporting passes.

  echo 1 > /sys/module/page_reporting/parameters/flush

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 mm/page_reporting.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/mm/page_reporting.c b/mm/page_reporting.c
index 841dcd64777d1..31331df565c44 100644
--- a/mm/page_reporting.c
+++ b/mm/page_reporting.c
@@ -360,6 +360,36 @@ static void page_reporting_process(struct work_struct *work)
 static DEFINE_MUTEX(page_reporting_mutex);
 DEFINE_STATIC_KEY_FALSE(page_reporting_enabled);
 
+static int page_reporting_flush_set(const char *val,
+				    const struct kernel_param *kp)
+{
+	struct page_reporting_dev_info *prdev;
+	unsigned int value;
+	int err;
+
+	err = kstrtouint(val, 0, &value);
+	if (err)
+		return err;
+	if (value != 1)
+		return -EINVAL;
+
+	mutex_lock(&page_reporting_mutex);
+	prdev = rcu_dereference_protected(pr_dev_info,
+				lockdep_is_held(&page_reporting_mutex));
+	if (prdev) {
+		__page_reporting_request(prdev);
+		flush_delayed_work(&prdev->work);
+	}
+	mutex_unlock(&page_reporting_mutex);
+	return 0;
+}
+
+static const struct kernel_param_ops flush_ops = {
+	.set = page_reporting_flush_set,
+};
+module_param_cb(flush, &flush_ops, NULL, 0200);
+MODULE_PARM_DESC(flush, "Write 1 to trigger immediate page reporting");
+
 int page_reporting_register(struct page_reporting_dev_info *prdev)
 {
 	int err = 0;
-- 
MST

