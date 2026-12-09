Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822746;
	b=NpULOAhPRtK/OJneg9+pqPGbg3ZMhETL+DEscxqIx67ZedqW4L5Bz9RTgZGuYUGbqd/r
	 OSGZSB+ZW0dcwLoDTpxTs8LuEhFvGcuUjTdAERnJ0gCxFyKe6kuG1HcagEA30REwA/DGp
	 slVwDYDKO2dIxuoDLdnc7qHnMhvUUqVi652YMpD3h1z1tQaP0cWQC4uVipLnAYfm/rZ9U
	 d+O09I49rNHTrnj3fFgMXL5gdqtC6UycEbxZ+azcWkR4BjGAPn14EX1gkf/5rh0dYhcLg
	 P88tbn0k8Vfskkc5dbol7fNf2lfc9RMZ6uz5ojltws+kb0dE+4+j6EYdO+NDcXPcThg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822746;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=caFirnzwvm0UkA6+Ai4psd4Ptok9oeMfTTMA7ZcFy8I=;
	b=BOGrTfn7e7d/04k2NWVLe4YdzX1M+g8H4tLdHma7CHkGDJiMJ6QmrBMRCtVOjmQINZKr
	 jc8V1NGkq99zZbfJ525ZoLVyPPY2T9J0wcYSzPz3/oWEe8DaI2cwaY7JSX6gkre0z5dAo
	 aB5KZzp4J12zbjW6mn4FWjgOxLJSxeNoMRV1+xqQSvbXNOZ+tetkDGz/NbTHXOudUQu9K
	 et4G96CSBNdhrB0F+EK+iRMrQhtXkxzW9iMnma3NNJJ5h+2qHA6EOhpJrGRolTnt+SpGf
	 8bawauLINdSOexRLrxu0WwZMf0dxgNuqgNqeQJz3WU8c4WCtDN0Er+CKWQk4GHqsZGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4Mp5HZH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SCDrHt4J;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E168606A684
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E168606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4Mp5HZH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SCDrHt4J
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkVD3088312
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 13:25:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=caFirnzwvm0
	UkA6+Ai4psd4Ptok9oeMfTTMA7ZcFy8I=; b=h4Mp5HZH9YpTxez3bVz4AT6OUkX
	N6O1ZhbxxH58oztRZSvw2MPTAq9GVkbXqZ0532R+y5R7t3H8sZk4WrxPci4DEyKq
	svVwCEzk0ZX1WRqxYf7R15KgNR08Qi24z5gKEYodZBYFeo5HOfPqwN3yol0g80sF
	29jSjm6t6vhWvlMj8P7G0980xZjUWAt1usC1kfdeuRaKqMihonpNJTRjBbNnm0jo
	swYQOb/CAdQt0Uz5U4+epaao1XPlPbaDqfRfj6MDMOBjrwSZyn9oKOq2ktQbc1f7
	XVjZtwNThASQufGAzU3b3ShYqg2ptCIlO/NLomwCfcS99VLzjsJd/+z4HmQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173smm1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:25:45 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ca6405c20so32878381cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822745; x=1797427545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=caFirnzwvm0UkA6+Ai4psd4Ptok9oeMfTTMA7ZcFy8I=;
        b=SCDrHt4Jn8C5+bH80hfFndZNvFMJwIuBs1wYRZBQL99m//4M8+x/FhivNbkcej7vGc
         skV3lu/yU+gSbPP8JtUBRVVzaFAkpmHlwVf7T0WiTjXwM9Fkkxci+jKMgtgQD5LO01PA
         mefxqKesz9mps3uCzPalA2KNIRBeduO43doxF2Ahfg8kmuMLZEUQTTSL+xQjbwrp/1Uv
         VZyGxWinXeTf9NT6HJ+fKX+6VnXI4/2owj+ZwARLSguOa+8gKn9RiDtZrdml8nATo8uX
         i3hLzKUm0R+X1QzDliIChxU8Rp25/QssWX+52bzLDW0rA930sYnRcHDLmjM7uFlzHClC
         LlEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822745; x=1797427545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=caFirnzwvm0UkA6+Ai4psd4Ptok9oeMfTTMA7ZcFy8I=;
        b=CGttprdHQQHhXv6NFYEvmdRqt49ujGrFW8PkrNfMe0M+dxijC9Xh17Cd6S099Z7GO/
         tTmN9Gib0lPHEmda+gZ4eGOrIk2V/rxaZ8DkDEA9J4sugTyxH21gyfBPHMyJh1+Gvqh2
         HVryLxSJIe33stN++NCcRKqLBh71VjIr8aX1M0CHggDE15QwRBnWZ3EYoym3Ew2RzLUW
         WqC04nk5+lAyEzO7slSAnxlA1FNGd0ht3s7/i8NRgHNajLOdXrx/XGoUT7Lc7j4Y20Qy
         bqNSjRp8nb/Iyl3pcnt5Kc13x1AbBn3A3qsb0xp7Lux8RC/UUvIDvqbVZj7ZK1OEZQbt
         g58A==
X-Forwarded-Encrypted: i=1; AL+hErFzoKVHsYUwPBvzWcFBsgCNG50JpWqKbqBhFaPIBlQ6pVZw0LyzXGKIEE9+jqLWWMMyC0GLcNVX06GaVsE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xDBy3PzvHHEoxX1r2O0EmJZHV7B0ihdL+jlXjKwj/J+WuVR66
	qtbBQonvpnE3ZLd7Uk7ZbSjo8ORmICbc6yGKgfOtLp7EK4/1jJWitrdiQBdbOLBwmacakSP5Uy/
	hn6h6JuKVCkBlfPTahUWAaS4dOFUDcCGlh7B0vEhWeT2rK1Dgv8B2Dk7WJhHb74GzRW4=
X-Gm-Gg: AZFdTZeyKO+fZElbz31Fe7C6Gn/Xel7QpCOMMJP+6ZSh71rD4BFHpX6sPxB75kelsKu
	YzMnoGbop04f1Cj4wbvYSFWWY093WnPAHl/qcrDaOSjzYgj/oA4ZCiQF7Vi0gdqcFqutk/FphlR
	6lO8pkHLU9svv+SI6O4A07UX4DX4nYvkDhEqDT0RcUHsytxpkA3/xBRSVKVEjxqBUxX+PlP0frf
	I0SqcnQNebRaJLgScNTF/9Mzs2FjtzsgunSnLwOLBVgoqojehxeL/xgq0KqiJg6Ptb7q/xp2qdK
	c3/Aa0ddq6mg9shlBu9ycEZsvn2dM7xZaUQoQbeqFEqLs16671+jev9L8cy/SxA/fYHMDl2HKgq
	BabvzapyFBV2spcR7nDIEV7UL70FPz4GYgJ+lj/PP2OfS4U/yUTNmGm4U0GKgnvlu0I5BOr7Q9Y
	F5EiN00g//1QhKuLNmIHfDCuevTSClN/k=
X-Received: by 2002:ac8:5e12:0:b0:536:54b3:157 with SMTP id d75a77b69052e-55e67b61967mr89799961cf.26.1796822744498;
        Wed, 09 Dec 2026 05:25:44 -0800 (PST)
X-Received: by 2002:ac8:5e12:0:b0:536:54b3:157 with SMTP id d75a77b69052e-55e67b61967mr89799481cf.26.1796822743851;
        Wed, 09 Dec 2026 05:25:43 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66630454sm678873a12.7.2026.12.09.05.25.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:25:42 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>, Brian Masney <bmasney@redhat.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH 1/2] driver core: Fix race between sync_list flush and driver cleanup
Date: Wed,  9 Dec 2026 14:25:24 +0100
Message-ID: <20261209132530.168320-2-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
References: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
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
X-Proofpoint-GUID: YPLPHilbZuFY6_G7AX0CjVcFXxkwErT1
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b1956d9 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=a0YK67629HgDkHqZEj8A:9 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX9K399mX/RLVQ
 Ri7c5IgOJa1gWPe1V2z3vusEhyLFyLhiWpEW3VFYw7JnF4mxcgOY/w1I0JU0o9yrEQCUN+XuM0K
 5SW55VgqVLDGi8o9QMDwFZEjgQWht20=
X-Proofpoint-ORIG-GUID: YPLPHilbZuFY6_G7AX0CjVcFXxkwErT1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX67OlDRXc4r9L
 IMEzpP/IszyC229pbyPWuJ9MnynKi2XD7Wk88yHGPvupN7xwBDZdrHM8VevkkVqAa1OgrYVCq5i
 Ood5+1n/Cr5aOuP2mq+1uQ0GYc4dF7w5xeJh9TbblmJC3KvTV6+61Aqu1hSnP+SjJMrwTGI7dGI
 Czx6LWkyoAk4b9oa2bdwhs0qHYBJ8iUG3JbVWIJ8diOfq9xX7uh/JaIcHUPjOK2SpO2tqVkR1Va
 sb8yQPI6KF3oCevl9v7yk4hCTxNYUyuZb6Ng8F+jPHxGHhCWw4jW+mF2p9cHAezVYk0cn0t7NOB
 Vb0umIinK2oByLhHe0s0xD0e++ezrEnHvO7M7w+Wcizrk70TC1CykQPdlzekpBrNR4IjcyFayO8
 ZwVcJVtsyqXmkxbIWwKNYYvTGYls9LOkO6+rHXoCRB56SuPw7Mg02qhQAr+Gdy/c8DAaoSU9kxE
 ehkRsjJ9EkogtjqCftA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090050

The device_links_flush_sync_list() operates on the transient sync_list and
without holding the device_links_lock. In parallel, it's perfectly possible
that device_links_driver_cleanup() unlinks a device from the transient
sync_list, while the flusher may be iterating over it, because the
dev->links.defer_sync node is being used for both the deferred_sync list
and the transient sync_list.

In this scenario, the flusher would typically fail to drop the reference to
the device that was bumped earlier by __device_links_queue_sync_state().
More importantly, if the unlinked device happens to be the entry that the
flusher has already cached as the next one, the transient list would become
corrupted, leading to even worse problems.

Let's fix this by removing a device only if it's on the deferred_sync list
in device_links_driver_cleanup().

Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
Cc: stable@vger.kernel.org
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---
 drivers/base/core.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..ff64fa20b693 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1565,6 +1565,7 @@ void device_links_no_driver(struct device *dev)
 void device_links_driver_cleanup(struct device *dev)
 {
 	struct device_link *link, *ln;
+	struct device *pos;
 
 	device_links_write_lock();
 
@@ -1587,7 +1588,17 @@ void device_links_driver_cleanup(struct device *dev)
 		WRITE_ONCE(link->status, DL_STATE_DORMANT);
 	}
 
-	list_del_init(&dev->links.defer_sync);
+	/*
+	 * If the device is on a transient sync_list leave it there to be
+	 * processed later on, but delete it from the deferred_sync list.
+	 */
+	list_for_each_entry(pos, &deferred_sync, links.defer_sync) {
+		if (pos == dev) {
+			list_del_init(&dev->links.defer_sync);
+			break;
+		}
+	}
+
 	__device_links_no_driver(dev);
 
 	device_links_write_unlock();
-- 
2.43.0

