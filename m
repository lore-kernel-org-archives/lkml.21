Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530407;
	b=AxrEzs2y90payQkyYeMBrjcWQpI4zPkM6Nk6L74DEjHGZLML+Q+lw4oPxtUCggjhGCgD
	 w54ApzS+/jT3T18x+YrEr//Xy8A3VUkZTCBXvhniVqJd5O46epW6sjmMhqsq3aKq45F9D
	 G25fCVDxoLHtNXnzNTXSG2MskfAIHOOWg/JkCKLH20cn9jR3IJdljtKZr0+zhRadWbnn7
	 XpkNRtey1SG4sa5WNlx1TPcSSu3DKmff0TmtDmyaLYKOZYIiaTo79nhfoDIECXslPo3Br
	 WK6D3SJOYfI666Z2lB724eNA/9ODy+Fk+XjlI7d6HvWtoK6nqnceiclGKJjrwFjdDtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530407;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
	b=dqh3+QBe+3pRYi4bEQFHh9GrsJPgN4mzJ0wmQWComxs3U5xr/DCrUf2QzrRAuVAzarhP
	 mRuLo7LZEzAldkBfKgVWzE7tMRTTf+ioU9cbB/vEtFD2+ur9J9WBnsqjMOoig9Wqs1eSV
	 aejWd/ruhue2ocGkg3KB/u7TRCtCHP6Lpoq1g9KUkL1BJJAMAYc5aDhGHnuSXyytjMs7V
	 thCmRQVSl6LzhVpyhErF5j3/Nqnt4X/y/WGtOcfoG4TFlLi9twnwxA/4AZLT3qcBtfdn7
	 6UIWJ724pw5MBstTvDzy83u9szheXKl6JqeZpKtXSSZ01selsSJ7NqQPZmQZCgKZmFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="f6pcXx/K";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cwUfb2nN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A551606A684
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A551606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6pcXx/K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cwUfb2nN
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8lua674036
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=; b=f6pcXx/KZcK1bWdP
	i+/hFBW5ukgidznbI9N/WM1a3V1y979a5knJHhQ5nHFDuV42R1L4le7zBhwiEiir
	iqzNtVknxwwxXHOBdwElWRAZvXfuEmbKLJLS/O/APKTKTrpV7TOCFsdNct4/us4Y
	I6lk1HyXJLAmraNfzB0OaTs327VbgkmypxhScDlLfCFFkzrSIuTRFdKRjXK52zkn
	cpJ0OPdFZ/EtqEldCbhN4fKdHWtHtRHfgweNDlnLsRvY69iEKU6jEuXvOaZ5TSv1
	/APot91dUkgJHtwK6iVTEMzfTLSt1G9cI0W1P6mm9oDMG45scUZHTU6PEhPoO1Xw
	oFeDPQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce9yra-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:04 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso929086a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797530404; x=1798135204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
        b=cwUfb2nNURBOo7letO67pgIxeC8e5fFiThkZROqfEpQGZip1iZVWezirfHvFYrnmsc
         R3Po1bKo3J6Uw6gG0676wf8qCTVBOtEAgYAGfp5KdI/vmwpp4jGg+7MAx852/ipW4b55
         b70V3kHxBDHq9Fiv23jRPZRsTn1t91JiBVQTU9YnzxV9Ycvkiuw1v6O6xuJsNJqtiq59
         B9eO8gNs9IKqietiRhlglvVxcY0mZT3N5oi51TiQ6CHErLjM3/qON77xXkSbZ5v88Ibj
         MHp3ugh5j2K5ybj3PrTJvAQjpW32zWIlArxxUdmIit/Ux8rfBWiAACQWvVl2Du2Ytdgm
         DLyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530404; x=1798135204;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
        b=aGkA55ecRq2IqQxr7GueHPl9yQwjGPisdh4exoJJlJx6CVVQL4+ODn7rGl5rvzt9ST
         nog9FYOnEuXv2oAXl+cfIpjxW1cTBCO8B2Xsfq5GT/A+03KVQl5ueAZNnylc1t0KME68
         FUcwtMDRIrNyWYXSs1b7ZcpJXsBEk9pQu4CV2mrqZotgQDeh1U5r3MNr21QUXw/Uflhf
         W3f1pvCZ6hj4mfcFwuJqkjiQ3DipKKoQKh3HiavXGcBxJi0zIoy2SuT0nGS1D/Iiga1a
         NnlqU0WdDYQ87HS2AMaQK8+LdlgF80BPessiSaRp6qqSp9Nv6ui/ea32eo7D3m1nNgux
         oTbg==
X-Forwarded-Encrypted: i=1; AL+hErHbtNZK0/X9IroC3IU2zL4xL+CHQVdso78TU3r4/o+FuwuLFTRnKMCpwp21eQ9wx0QWl1R7HCHlrI6qCQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEU1syz0130AxjZUdThFVNC2YdbERUg+T8wcGPAIHZEJfTGXxxd
	mhRzo/3OabXaSAkfVrNaVFQAnXHl7EpZQvmUGY4CVt0bBmXGWzmGUQhpSySl1SKXlCXwasM2hml
	DjrswonFBnBP5ByD3mntdRzGZ1zCWoQOrIog+YE944shBi11ZB0IafbbnaFugXS4Um64=
X-Gm-Gg: AZFdTZdiR33aTUmOPXGdiBPBbUiFHBrvBff3eTkCAA7KpWF576ldu/1qKRWoKzCPfVp
	PYUWE70sWt4cRHCI/ydfLha7QjUQnUsKSRd5ZDmKHW8RL5keXaiwzK5kImQynXvymwpWuG0Tx/D
	ACBD71c4RMaryC2CqiD43ew8BbaMy/3tffrxREE9PRgFJxSsKENSpc5goSUhJKt4BtP3L950saK
	q88N9R87QUq9FjnuMVhe11Cryw27QXO6HXbIhFRtX5dEWk5xYylF4sCy0jTvLcoa+53CNuySvMt
	MUv9+HDGDGDi3JuVuDmkIvdp9xHchUVz1Sl+1iD7dhnBwhpt4o8hdz4P5sZJt9qh890Bb+SVr0U
	D9CyiQjo3Xi8O/Ccv1VODEbAp/AOwUzmIlhRwqe6FlJc9SMWl6MZvKLRcYlJkytRywE6ACBckm1
	qCFTUHn4Zsp6SiGpZlwKmICdzeqGRg9JPDkyXQvVLUNW6V4OHdO0uBilToA90uvNBZldZiB9Bb
X-Received: by 2002:a17:90b:3904:b0:3b7:e592:979a with SMTP id 98e67ed59e1d1-3b96f55a254mr1874602a91.8.1797530403835;
        Thu, 17 Dec 2026 10:00:03 -0800 (PST)
X-Received: by 2002:a17:90b:3904:b0:3b7:e592:979a with SMTP id 98e67ed59e1d1-3b96f55a254mr1874582a91.8.1797530403318;
        Thu, 17 Dec 2026 10:00:03 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951712b8esm11372413a91.1.2026.12.17.10.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:02 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v6 2/7] dma-buf: Add some cleanup
Date: Thu, 17 Dec 2026 09:59:48 -0800
Message-ID: <20261217175957.31567-3-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
References: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b242324 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=zd2uoN0lAAAA:8 a=VOolQKjqcHa52rGnd3QA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: DEeJ1DuW_BkWXYlzfJF2Ue_VEDpGtzrs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX1AtebniasSz5
 +Gk9OrZlmySwdF+wIWlHnSxk4JwFT6SYb0RVeUH0LwQBCabOz/ZtdbBPPaXig6/rL7gp/X8FEnQ
 BkvGggEOLDdPoIGc8v0byi49DN5YYZA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfXwJJmWf3Y5Hmo
 GxOtTMK4KtRPokE1m8cXVJggVOi3L7hPIvPtDO7ogYCk98Nw4RZR5R9z0w6CUgi4fLkOWh7BZZf
 2ofbY3m4v2x6HnQ/Poz6PQ8K1bR3qTG/1SVxWjA1KXjk0yJyzJK8w2zu4NuBnaQ+GsdnxeH0X4N
 BZhQ0ZW8zbAv8rTbKzEq+cclgrwNkUhsfq+L2wwxxbQcL/RAO1JD2NxGJffbCq1t4E4ts0Igugg
 MwS1ZnM/YSEzY+M0vOT6qgmdBcFlrQLX7Odu2JvX97VQ13BnFFmnc5+pDeaXS5Bm96ozTHAU/N7
 Apjgx9LzSzXcmUKSzoIQIEqIlFGvouqmaVnotZJ6FvJyKN4yelDPgRXyCKWXOX55Bx9Kc6kYGSc
 Ml9UYXCSEcHaW1s1kgM1pQuMK0thjwdm10nwgYDDP9cNZsT1HDewHQqz2heZdO4KALgKB9Ab1Lo
 509HXF0wXDnr0+6H4sA==
X-Proofpoint-GUID: DEeJ1DuW_BkWXYlzfJF2Ue_VEDpGtzrs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170071

So we can use __free(dma_buf) for automatically dropping a dmabuf
reference when it goes out of scope.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
Reviewed-by: Christian König <christian.koenig@amd.com>
---
 include/linux/dma-buf.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/dma-buf.h b/include/linux/dma-buf.h
index d15b2b31d3c9..16c026524578 100644
--- a/include/linux/dma-buf.h
+++ b/include/linux/dma-buf.h
@@ -571,6 +571,8 @@ void dma_buf_fd_install(struct dma_buf *dmabuf, int fd);
 struct dma_buf *dma_buf_get(int fd);
 void dma_buf_put(struct dma_buf *dmabuf);
 
+DEFINE_FREE(dma_buf, struct dma_buf *, if (!IS_ERR_OR_NULL(_T)) dma_buf_put(_T))
+
 struct sg_table *dma_buf_map_attachment(struct dma_buf_attachment *,
 					enum dma_data_direction);
 void dma_buf_unmap_attachment(struct dma_buf_attachment *, struct sg_table *,
-- 
2.56.1

