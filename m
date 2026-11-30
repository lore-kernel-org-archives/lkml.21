Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.92
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067089;
	b=KTVKzIMEoCjL0qromAg6yUAiQgU0SGrplMrWc9U/t3H24i1yhMGPCp4tkMUB8E+V8i9U
	 bV07Qj8wR6nJKNnE8Xvccnjl/Lzg+u+5oWP1h+WxyIhilGdKF6RX9qga/mcEeeeaDqznl
	 tnMBED7SZeYb8Rfl0jG45dut5HwzYkmzcPAOmilWUCXGGqjgO3cTWCTvfgIw3aYM0Kh5z
	 N3VnlznOUbDnB7PRhLwQkhD0b6tHQXcNqbxbczftJbQYtT3xc8YXC/kcXnEyiS2Lfj+jR
	 hJig6LwL4yEz/OdIS/3VHAkhk2QAEPUs6W4flgArXvVZ/T+W2qalHr3nhKPjKY4jzEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067089;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Zf3xVZQ6YoNiys9HcvFKVUWjPHIrhVxiTee18NoXZGM=;
	b=alXV0turLXZlS+OJWshgq5R5lcRO9bWgxIgmfH4VvAVBcBGCK/LXQsrNXXE/WwYeh/Jr
	 vfsTLeKiibl6uWNffae0XbF23XzLQSZT46OaoaUOL4lk21klAtO3G7oXZB8kLQU2zcnnl
	 nzB5Mo03tar9BUN4NYJKU9d5UDCMo/CJX26x6+gjQawlQpfSD4Bu/Z6kMxjYLWlNYCDdE
	 omsV8Igvo2as4mPIu4lKRGa6DVLIkPUcLgPU0ChsPlUucb5usGv5TYDFt01mTV6LV2cef
	 rFyd1RANJz32QLm54PwHLMSFKlb8+YDDIIMld2y1rt4moNFIFsPsWmyuFOCCvCuEyRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=GsRk2KQ+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.189.92
Received: from YT3PR01CU008.outbound.protection.outlook.com (mail-canadacentralazon11020092.outbound.protection.outlook.com [52.101.189.92])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745D6606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745D6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=GsRk2KQ+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n67k8Zk0YZ/9jAD+bjzV69YBNTviHK6gJwvGW0GxigexzPM+ltAHEJjl3euQiA++EwdJOnKHDmFePtjP+JS+HJ37NekoWMs4ET7nhyFIhsdFTz2dgi/zwH9Qvec45qC61Cddg/gd/e0imI7+f45VNvHr7TNW6vdFI/9nAuv1U4F/VwruMl2imEOPezqgm0AOi82cL+gaONFf3P/BYVhcv3QC7l8bnU926bN6l2D8/WlYemvB9sHH9GnKu89k3tFe5gcNUef2kYjsJJtZerV4kA1mYdEAHz94wUpTZRfsNOxdpIPJVDwQFxePLjC8E6vdBBkuw4MOA0nnT+Yffkrw2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zf3xVZQ6YoNiys9HcvFKVUWjPHIrhVxiTee18NoXZGM=;
 b=Xtqphx/6E0G/l1qo4gWMc0BjByHVmKMVhWn85T6ih/eJt2zek3yDb8jIio9PAOcC8Fx6crUoomzZGpPvyO0HOLhE1kLGiySLCXtx47bQP1tqj3O0cCca9aorCZR9S67WPL2HYwYCs6f6ERT+F1GomeFoR8hgHBjgkfaCWkHtltmV8uvDnFvLhHrK8tVetQzlwsMQKjB3Yzmq5cXL+471FPeGU3rFGLBOaqVJ5iOnXgDl2mjZTzwDTUmQT4ctygdNGFWZtzmu2kkvblg4YRSCjFYM7a0tB2WFEq+eeJtxlPL6fUq1n2Tal6d1Qz1DNKg57K5rcnlGOC/Q8Pe6n2Gsrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zf3xVZQ6YoNiys9HcvFKVUWjPHIrhVxiTee18NoXZGM=;
 b=GsRk2KQ+B89+iNTWv7QkEjSG8X9zjLn6PkimPYvjEcy4LycKu/ZNT1FarnAErwCpvfVlogznrFyMSFkj9fW53gKOrElytwmt7CcrmiZkUdFF3YIGQyn9TeB/jUaHOHuRIc4VvdyXwxCLivEL8GfXSxKciIb404n/16195FRjPZ2Lds5iIV/oh9jstF21FX3RT6nxOEccg3UIvS/MzTDbo+87aRDK7eKwxHD2r6J3G09DijpRc4ePdRA7IGINiZOjy9iN3smiXl/Qvbe9gHm4Xz6b5RAzwpcOy6q/Ur/BC8SBOvZlyn1zdQRs1bM8Y6uVhjn4gcMu3UF1t1iAQxlFAw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT3PR01MB9122.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:7f::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 19:31:20 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 19:31:20 +0000
Message-ID: <cb598f55-5140-4ebc-a14c-aedb5a808b15@efficios.com>
Date: Mon, 30 Nov 2026 14:31:18 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
To: Steven Rostedt <rostedt@goodmis.org>, Dave Hansen <dave.hansen@intel.com>
Cc: Valentin Schneider <vschneid@redhat.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, x86@kernel.org, Thomas Gleixner <tglx@linutronix.de>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Josh Poimboeuf <jpoimboe@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Arnd Bergmann <arnd@arndb.de>, Frederic Weisbecker <frederic@kernel.org>,
 "Paul E. McKenney" <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>,
 Ard Biesheuvel <ardb@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
 Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett
 <josh@joshtriplett.org>, Boqun Feng <boqun.feng@gmail.com>,
 Uladzislau Rezki <urezki@gmail.com>, Mel Gorman <mgorman@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>,
 Masahiro Yamada <masahiroy@kernel.org>, Han Shen <shenhan@google.com>,
 Rik van Riel <riel@surriel.com>, Jann Horn <jannh@google.com>,
 Dan Carpenter <dan.carpenter@linaro.org>, Oleg Nesterov <oleg@redhat.com>,
 Juri Lelli <juri.lelli@redhat.com>, Clark Williams <williams@redhat.com>,
 Tomas Glozar <tglozar@redhat.com>, Yair Podemsky <ypodemsk@redhat.com>,
 Marcelo Tosatti <mtosatti@redhat.com>, Daniel Wagner <dwagner@suse.de>,
 Petr Tesarik <ptesarik@suse.com>, Shrikanth Hegde <sshegde@linux.ibm.com>,
 Dan Beimborn <Dan.Beimborn@qube-rt.com>,
 Pak Hung Vincent Chiu <pak-hung.chiu@qube-rt.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
 <20261130124446.72136a89@gandalf.local.home>
 <75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
 <20261130135027.364e6272@gandalf.local.home>
 <85c2ea19-a274-4a64-b8bb-b30ba3b7ef55@intel.com>
 <20261130141551.48e2a4a2@gandalf.local.home>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <20261130141551.48e2a4a2@gandalf.local.home>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQBPR0101CA0239.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:66::22) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT3PR01MB9122:EE_
X-MS-Office365-Filtering-Correlation-Id: d76c1fec-768b-4209-db98-08df4f1882d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|4143699003|22082099003|20046099003|18002099003|3023799007|261022105027099003|10067099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261021135927099003|261022075727099003|261021121427099003|261021123027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	G1W/05k+54DADfbqW0lLVT9g8TUoehmRJrxwaMquNRCZi0oI7XiPGlaYznNFHUi1hg+qLxE+CHtYsR4Y39/u+cUIG8pz5/Av7Zxh1nxbJqrnP9mJtXhigMmVvirwTLBY1n05kOelbts466TS1qmrfSMELbM+WfYXqS7WeA52+dp0BOHDBMYKuoS2IEnc2w6PasmYhyAR8AXUmklnFHUh2Lc4ODZxp9p4GN26yaLSCPStBU2SJTgua+dOcYXRmRo5cWX/gUCAsJ/E+UQKNWq9mi+HklPCy78PCGrblRMfTWeMoDb17IKCqJpDdolaCY8pko5UqKn1ZTk+qHLF1KR9MjEoGoKuJfPopIPon9GgD/kabe+J61f4O0yYByXTIpr9A0L0SBg6sXCyIcfSryc+wgwQGi7+Kdq+j8sFr4Yi62la6MNwtxmWtHn6y4lTJbMFeR9umZZnkVahn5bV1WHspLH25bWePQY0vbGkev6l1CbMJNNAytNQYVkhaW7TtW7ULFh4IERHvaVDgTDK43VYjDO/60ttIQR33+30BhDYnEE9ROTt9+zcVvmpums6qvQrt8UecN7ictk9och50JoNny6Ur3rj0rax+mN+dCPiN8A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(4143699003)(22082099003)(20046099003)(18002099003)(3023799007)(261022105027099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261021135927099003)(261022075727099003)(261021121427099003)(261021123027099003)(261028144727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TWZ3SDdOdWEzZzdoOFJadDN5TnMwQzdvakx3Skd6bjdhLzdHdHFsMkZBbkN2?=
 =?utf-8?B?NkdHM3FQemd2VVVubk14c1FPeVc0c0JhNzhJbjU1YUwwdndzRGNjYlNmaDVI?=
 =?utf-8?B?SkdTMHJtTlFUS0d4T2dHMVA5ckFvL2lsaUwwR2RPWFpBbk5oVTg4eER5TEpQ?=
 =?utf-8?B?dFhEdTJoT2dseTV6Wkg5ZkVMait1RkozdU9zZ3VzbFFoclo1Mm9tbVBiWG8z?=
 =?utf-8?B?dXh2SkxYN0dhZVF0SVc2R0kwY001dS9qdEYzL3ZaN2ZYalkwckxrVEozL0sv?=
 =?utf-8?B?MWtVK1doa2V3QkdVakUxck1pTWRxRWtZQk5yQlVxNDRoL0wvclZxVWdXRkVz?=
 =?utf-8?B?QmtUbUpYUzUrVkI1ZVBoejlYYkVuYUdnR2EwbytNYTJ4V2I4MHRQenBIVmpt?=
 =?utf-8?B?ODJYdkFuKzlaZW8xeGhiakN4V002SVM4dkEvMGZSbDcySnJwdFpvVDIrdXI3?=
 =?utf-8?B?ZXlDVUNqaVFqUm9VTjM4ZkxVRElZR3dUT2V4SXRyMTJiZDR6UDlGRFkzaWZR?=
 =?utf-8?B?L09iMm5KMkMvYW1QZEpiUGlZWXo0azNEaTk5d1lYcFArSjJUakJTWXE1elhq?=
 =?utf-8?B?Z0hDRmsvTjFTcGNiYnFWU0VaSXRGTDBJMjQ2dnJsaGZoMnhwYUNlZVlWVzVh?=
 =?utf-8?B?endjZ2t1ZGF6dDNSOEgzS0xia1F1U1RIYkZ1K2E1NTJFcVd2NXAzZGNUSFBv?=
 =?utf-8?B?cDZyUlI4WHZuT3hwSXdBMTM5U0MwSDR6U3RnUXhRMGxjcW44RnZmWXR3a0o2?=
 =?utf-8?B?bFVDS3E3SndXejFYa0ljdEpSTkdPenhtSFQxZ2o4Q3orcGZrbUxXajZPcnpS?=
 =?utf-8?B?MXZHWDFuNDNXNi81VE83NXlpNWttSzJUMzJnQU9MeXBjMS81QUxiVFBWMEVm?=
 =?utf-8?B?elpEQ1dvZ09tSXE0Z1IweEF5U212K3hucUtma3dBeWJzVk1NU2FDS2RudHcr?=
 =?utf-8?B?b1hwMEhFNW1CUmdsTVdsRXYrWTVQak5CRFJ0ckdJSE9ZS0ZiTlFpQ3dVVkVm?=
 =?utf-8?B?dVl5REpwaXZ0aDZLRjZGOS9QK2g1bHdjNEVkR0lac3RrM3JJZkRJdWpFSGdU?=
 =?utf-8?B?UHBKbkNtTjRFaE9LK2M0QW05Y0ZNUGNubWl2bXVPL2o2OHNIbzU3alptcDNz?=
 =?utf-8?B?UDQ1RUNicHg3UkNxQzA1OWFScHY4U050SmxpSWJyeFRDdGFjUzNLSlN2SUpi?=
 =?utf-8?B?V3FuN0RyWjJKNUY5OVJ0NUJET29taDBJZ2Nic3RpclRTWnA0bDV5RXptNmdN?=
 =?utf-8?B?U1hJZXNkaFlzS0NadGNyeXh1bTVkM25XOXM2bFZjVmFqUFF1M1lLZndZM0Nt?=
 =?utf-8?B?YlFVZWhFb3poZjhOZGRsb3hpNkNHT1lZNHZCRzZXYk9BTDlyR0l4czcydnpp?=
 =?utf-8?B?eHhlcldPN2xGaG05RVZQQ1Y0c3BrWVM3c1dTaXYxbXhNaitCNFRXZW5lRkdL?=
 =?utf-8?B?dHFVM1ZwUDBSTEFvbVlJL0dRdWdqbUVNRFRZS1Z6cnUycmwvUHdwekdPOWc5?=
 =?utf-8?B?UHVwTTJMaG0xdVc1WndnVk9aQm1OS1hXT2Y0aUFlR21wOUNHZTBFQzJ5K2xR?=
 =?utf-8?B?RVd4Ums0YzJSZmxDRmttOXp6c2R4UkdNWkZKUzdEbTJEdEpYOG1QazlBQXVw?=
 =?utf-8?B?bmkzSmNoVjVqa2lTL05HdlVPSEMzWE5HcWtPaTJEdXlwK3VTT1lzL0tEUS8z?=
 =?utf-8?B?K2F3V0xKMWVPQ1YrUzZZR01qOERSZG05ZzdxWnBRQkFwTzlYMlo4amFYOGsr?=
 =?utf-8?B?ckVsYXBTNzlwM2lLeHhzKytyQ2ZUdk83bHY0ZVVITFBEL3cvaGxheUpSUFYv?=
 =?utf-8?B?OGI2OUtHaURJbEt6WU5xZHJacVBXZU1vQTVoVWtQNTlKb000aTBFS0RQU2FQ?=
 =?utf-8?B?T013ODFNOHJsakcrd0VEMkVReExuZjhxa1JDR2ViZTVmRDV2TndhaGMzVGRM?=
 =?utf-8?B?L1ZqZWRJNWx5VWxLSEEvTGhWbFFjRHdHeHdPVGw3MVVyUVRSVWorNFVwWU5B?=
 =?utf-8?B?blVsVUwxYXRUSzJZZGlGQlh6Q1hpb0ZxajRHOTY2RFlkRHd6cGQ5Y3prVlpQ?=
 =?utf-8?B?cmFlS1c5ZDNYMCtQbCtNbVNLRmx4ZkJvQzdWZnRDQVlaWkJTUER6bVVDUCt2?=
 =?utf-8?B?OHQ4SytrSXorZVhINkV2SVJ4cVFway9ReUpuOXJXbUc2UzZrUndKWGdnLzU1?=
 =?utf-8?B?bnJ4RHkvcWRjM2RQUVFLK2cvR3RVaEo0NzREaldOL0tBc09iRlVldTMyQko5?=
 =?utf-8?B?Y1pPQng3L3cvcWE1NUZnNVdEdWxNOVcxdGFoSXMyRFBXSmJkNWI0KzZHcytP?=
 =?utf-8?B?YUVmRkZyVkNPc2ozWTJVUWI5Rko1SXJadGdHU20wRWgzcUZaMnBSemhQQytk?=
 =?utf-8?Q?H6q/uzAwTG6awkDU=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d76c1fec-768b-4209-db98-08df4f1882d4
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:31:20.3589
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /YxQMqvxfiljg6HUgJlAoLFEBl96MJsjRQnwonqgVoTV9ZVMz+od3IxbxjS2ShiPSnzfcCiwUN4VXNueuRmatAFRZsXoNEMnLMTXbaYuXdA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT3PR01MB9122

On 2026-11-30 14:15, Steven Rostedt wrote:
> On Mon, 30 Nov 2026 11:04:24 -0800
> Dave Hansen <dave.hansen@intel.com> wrote:
> 
>> On 11/30/26 10:50, Steven Rostedt wrote:
>>>> A. Get a Meltdown-free CPU.
>>>>    Pro: Simpler kernel maintenance forever
>>>>    Con: Lots of otherwise-fine CPUs can't avoid the IPIs  
>>> I guess my question is why does a Meltdown-free CPU not need the IPIs?  
>>
>> Oh, that is a good question. I was forgetting how this thing actually works.
>>
>> I was wrong: meltdown-free CPUs don't get to skip the IPIs. They just
>> don't have to worry about the per-cpu data structures being unmapped
>> when they come back in to the kernel.
>>
>> But there did end up being some substantial complexity with the per-cpu
>> variables to make PTI work correctly. That's the part I was reacting to.
>>
>> My overall reaction is still the same, though: too much pain for too
>> little gain. There has to be a simpler way to do this.
> 
> I will say that there's a big demand for this in my new industry where we
> run most our work in user space under NO_HZ mode where people get really
> upset when their applications get interrupted by the kernel.
> 
> Without this, just enabling tracing (including perf) on any CPU causes a
> big disruption to the system.
> 
> Maybe there's a simpler way to do this, but this isn't a niche market. It's
> pretty much all of the financial industry and likely other use cases as well.

My understanding of the high level dilemma here is as follows:

1- the kernel needs to learn about quiescence of all CPUs (e.g. context
   synchronizing instructions) when it does code patching.

2- currently IPIs are sent to each non-idle CPU to achieve this.

3- NO_HZ userspace is allergic to IPI delays.


How about the following idea:

Introduce a new vDSO which can be called periodically from NO_HZ userspace
to note kernel quiescence for that CPU. It would do so by incrementing a
counter in the rseq per-thread area from userspace. Observing this counter
increment would allow the kernel to detect that this CPU was running in
userspace at some point between the two loads of that field from the kernel.
Those loads from the kernel would happen from remote CPUs. The running thread
on the NO_HZ CPU would be guaranteed stable by the rq lock.

Let me know if this may work, or if I'm missing the point entirely.

Thanks!

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
