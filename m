Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519277;
	b=0obRKdop4qyPwnKBmUm+gu6dXb6/g43EcicevJNXR4mJlsrXXXuJTB8QMBzujCp5MhCI
	 f3AFSEj6lc/w9fvMckYuLDb5svLlaWIvGHPBQ3jZJaGq5oQOmhzlkewHQqXe94JEPxWPc
	 BIAWXxdmrXUczBJehW5wufRVQkr0z75BkO2L+tuQGVRkUVd5Aj/uXN+Jdl33f4YUkB3lM
	 RF8eHePe0tSBw4bv1w0jgCBsPVC0fqSNMjH6MATdROfKzPmaBtcXoolZXrKuEHC/04SWZ
	 HJnh161TZ3Hv6Et1qf5QlB92IgsTqfYgB05hmMclD9Jb8hml6l3+jrsZuGpZic2BBog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dBHUiK6OgIEgv/LtTIAngDaSwbazfh7O1qqU8zkOrdE=;
	b=t6VB2TSwCr3pBy/ISzAafwRjdpEVybfKZ/mw+o7gSLUltpX6C9p+/DoLte1lbnmeDjb2
	 rmc524FohCL3EnISR63tpca79JA1SXNeIJmBC7ByZcKl92C7GWvoigWIsoEUsKsm+Oynz
	 OU7S624GZRFSxR34lD4pbXXw0gtQv3Bgxw7E22M4hIWan02JgL1+/HYrAHF6/oJ+RVfn+
	 hdDCRUd4jOasut9GQS2CTuZ//Q9y2QG63wgiHt1nWpT9iTSxG6ABd4WaCsUFtsRT1zj1/
	 56jQDz0moxQdYzut/t0JZ0+LlzN/ZS1WWrnvls32o5dIgw/6glQc0VTvuUuiddj1HGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=dz3iGeb1;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33AA5606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33AA5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=dz3iGeb1
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso40619895ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1798519276; x=1799124076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dBHUiK6OgIEgv/LtTIAngDaSwbazfh7O1qqU8zkOrdE=;
        b=dz3iGeb1o+pvYWGn0UJ7YCWhm7w8s2piNSnreEKMXUO2RWwSqI4awZkxc0Bzd8z9to
         WwI9OyAHW43kdMieBR00ECWgVTEeySXvaqf0wSrFUmM4VGO+o5wImx8Tc9R2850rTslS
         ZSmB8lwmEO9hMu357trnLcVi7v7ndylqzySm6Q+9hhK3k6f1DFkDQZ8HV4xL0zrrcGjZ
         ijF3Cj3BB3kh3Q9x5/e+FvkYyHspETW8ymzns7hj/cLvQroqCjpiMZSlj3ssankiKf9Y
         8HYvgLB3gvLMtO10TIdDuq2gSU9VsTiJjc7v/2NiF6Cz74Ov2spQxzh3hCoay44Ex7QY
         1XIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519276; x=1799124076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dBHUiK6OgIEgv/LtTIAngDaSwbazfh7O1qqU8zkOrdE=;
        b=26fBik3dgMCfLZuXskWBXVBeOM2566U+Rers1C+UJy278xStyAj4xQaE5ZJPW1PM7w
         I50NJ8mi2sHymv2/0Zh16naTctsqRwRr4+f3glkoPqBqClFKWdkEArPmNHDn3F2CVUIz
         Ab5usBHvnPDdbSHd2D+DtD9wEPI6Vp3guu45vEsQgeVrhsq7bSg0+O6B5olc7MDbYXxO
         uEa2dcsm4EcsgjptcQ0DPbOYnfCcRVDkNPB+M/A52yfmvK3eyRGz4ntJ24WnPDeTmASr
         abCb2uR2JAkoivrEFDArb/HcyHL7f1EDE/pQglwSuwgmblRzJjfyvKdFJrBeJZ9KCa+I
         /eqA==
X-Forwarded-Encrypted: i=1; AL+hErHya9+jGeGjb9Kl4dufdAsDXEhm2PIvRV45dng6WAbpfTBw0I7ggXcaQERIGPeLsNfQ4ZV3iPS6A+h0Ajo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5j77lf7korciTfM/YxGogAMy8zZzkKwOXl3R0f9xozRixRfVG
	1h46P0D2lRJ4Z7xZpzZx3t6zP2cMGuzeiu/s1sNeLHKKq6kykrosliYbmcn5IPzOFVFu
X-Gm-Gg: AZFdTZdyfaRqtS8YUbTmtKd4geuvz2+6zSjb+Mrxe6CmqX9bE0hhCcFuI10X0+KqKM9
	o1SZdJ4Moq7JBWPplN1tpJfwaLYsNamxITEdWQ1OIMWCjHDX4MUsj7AifU7tYsVGzuihbwQp+M8
	3b9xUWCrXmAOWQR6SQJr26Afqa3t7e+fOUPiUyFhvWEwwMZH+RlTd33p5SX/FifxWxApt3nCNZl
	tZxuq2DRaezxYjkeFmpbI9ZFAnNvLeeTZe4B3DLaEQOmFRGO0Rf58Hb7UCdHvcyhBoaAixOZm+1
	JIO0KwYQioR4lUylTGBlxCnVNTf2Aio46r0NSx0T07MQeEZYn9hRp4kz4JQMIgmwFoiusE65JK8
	nLZFw0owHS5ikznW0xyr7YG5lwoctmMPRbkRcIIXwVDODR35zUNiZFwC6L5waui65SH/bA5jLN1
	zIkOCMKLVi/TqdoQVU74BwslRrlAb+Vw0knNMf6zmYkiqmVcRBVjow/W1XwP/WxtluU9X147fVG
	KKePK6cMY6qWYeZ+n7pQwKaQq7JSIhF9kPPHa3nlAvkAScw9EMLjEqnpjCEwavF3ex7QLhs/2wd
	Ay500Yz84qJe7MdPVw4g5h0ZSXDG5x4A/0c9cqdbljDhbl+jQ7DuRP/k3WYdlt8bmt8=
X-Received: by 2002:a17:902:d545:b0:2f0:3a37:c12b with SMTP id d9443c01a7336-2f7722fd370mr184596615ad.25.1798519276447;
        Mon, 28 Dec 2026 20:41:16 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm116639635ad.47.2026.12.28.20.41.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:41:16 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
To: Henry Martin <bsdhenrymartin@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH] libceph: fix client panic on MDS message with data but no data items
Date: Tue, 29 Dec 2026 04:41:10 +0000
Message-ID: <20261229044110.3453445-1-piyus@presceralabs.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261012143210.1681034-1-bsdhenrymartin@gmail.com>
References: <20261010073543.2912416-1-bsdhenrymartin@gmail.com> <20261012072851.3431644-1-amarkuze@redhat.com> <20261012143210.1681034-1-bsdhenrymartin@gmail.com>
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

Hi Henry, Alex,

On Mon, Oct 12, 2026 at 10:32:10PM +0800, Henry Martin wrote:
> For an MDS message with data_len > 0 the first hit in
> ceph_msg_data_cursor_init() is actually BUG_ON(length >
> msg->data_length) with data_length == 0

I can confirm that this BUG_ON is reachable. Our fuzzer hit it with a
fake monitor that sends a CEPH_MSG_MON_MAP with 16 bytes of data, and I
reproduced it on net/main (38541e187605) with msgr1 and with msgr2 in
crc and secure mode. With msgr1 it happens before the client has
authenticated the monitor.

I also tested the patch. It fixes msgr1 and msgr2 in crc mode, but
msgr2 in secure mode still crashes:

  kernel BUG at net/ceph/messenger.c:1070!
  RIP: 0010:ceph_msg_data_cursor_init
   setup_message_sgs
   ceph_con_v2_try_read
   ceph_con_workfn

In secure mode the data is not read through prepare_read_data(), so the
new check is never reached. All three cases go through
ceph_con_in_msg_alloc(), so a check of data_len against
msg->data_length there might cover them all (sparse reads would need to
be excluded).

I tested only monitor messages, not an MDS or a real cluster. I can
share the reproducer, and test a v2 if you send one.

The crash was found with an AI-assisted fuzzer, and I used an AI tool
to analyze it and to draft this mail.

Thanks,
Piyus
